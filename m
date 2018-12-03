From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afl-qemu: update to qemu 2.10.0, as specified by afl 2.52b
Date: Mon, 03 Dec 2018 21:41:06 +0000
Message-ID: <51398.rc238448007@nixpkgs.nixlore.dev>
In-Reply-To: <51398.rc238105291@nixpkgs.nixlore.dev>
References: <51398@nixpkgs.nixlore.dev> <51398.rc238105291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51398#discussion_r238448007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/afl/qemu.nix b/pkgs/tools/security/afl/qemu.nix
> @@ -37,14 +37,15 @@ stdenv.mkDerivation rec {
> [...]
> -      ./qemu-patches/syscall.patch
> -      ./qemu-patches/qemu-2.3.0-glibc-2.26.patch
> -    ];
> +  patches = [
> +    # patches extracted from afl source
> +    ./qemu-patches/elfload.patch
> +    ./qemu-patches/cpu-exec.patch
> +    ./qemu-patches/syscall.patch

Since you are not depending on the build output but the source, this should not be a problem either. Using "${avl.src}/qemu-patches/patch-name.patch" should work too.
