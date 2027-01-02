From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {curl,libgit2}: build without libssh2 by default
Date: Sat, 02 Jan 2027 17:00:48 +0000
Message-ID: <609755.rc5123411498@nixpkgs.nixlore.dev>
In-Reply-To: <609755.patch.96085794b832@nixpkgs.nixlore.dev>
References: <609755@nixpkgs.nixlore.dev> <609755.patch.96085794b832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609755#discussion_r5123411498
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
> @@ -45,6 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
>      inherit hash;
>    };
>  
> +  # default ssh command is usually found by $PATH, but for nixpkgs it makes sense to point it at openssh package
> +  postPatch = ''
> +    substituteInPlace src/libgit2/transports/ssh_exec.c \
> +      --replace-fail 'const char *default_ssh_cmd = "ssh";' 'const char *default_ssh_cmd = "${lib.getExe openssh'}";'

Do we need to patch `default_ssh_cmd`, what will it break if we just let `libgit` pick up the `ssh` binary from `$PATH`?

This might silently regress support for people opting to use openssh with kerberos support, and cloning from a remote using that (cc @benley @LeSuisse @de11n, who did touch that part in the past).

But this probably breaks `programs.ssh.package` in general when doing git clones (not just for using a kerberos flavour, but running some patches on top, for example `ssh-mldsa87-p384` support).
