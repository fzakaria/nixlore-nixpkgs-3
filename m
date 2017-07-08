From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs : fix bash-completion
Date: Sat, 08 Jul 2017 19:05:36 +0000
Message-ID: <27235.rc126288131@nixpkgs.nixlore.dev>
In-Reply-To: <27235.patch.25028cb750f9@nixpkgs.nixlore.dev>
References: <27235@nixpkgs.nixlore.dev> <27235.patch.25028cb750f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27235#discussion_r126288131
X-GitHub-Login: joachifm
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

I believe this can be simplified to
```
install -v -m 444 -D btrfs-completion $out/etc/bash_completion.d/btrfs
```
