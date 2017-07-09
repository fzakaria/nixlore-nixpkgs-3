From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs : fix bash-completion
Date: Sun, 09 Jul 2017 12:09:55 +0000
Message-ID: <27235.rc126302940@nixpkgs.nixlore.dev>
In-Reply-To: <27235.rc126288131@nixpkgs.nixlore.dev>
References: <27235@nixpkgs.nixlore.dev> <27235.rc126288131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27235#discussion_r126302940
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>    # This should be fine on all platforms so apply universally
>    patchPhase = "sed -i s/-O1/-O2/ configure";
>  
> +  postInstall = ''
> +    install -vd $out/etc/bash_completion.d
> +    install -vm 644 btrfs-completion $out/etc/bash_completion.d/btrfs

it does actually not make a difference since nix store is mounted read-only anyway.
