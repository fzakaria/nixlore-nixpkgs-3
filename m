From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afl-qemu: update to qemu 2.10.0, as specified by afl 2.52b
Date: Mon, 03 Dec 2018 21:16:22 +0000
Message-ID: <51398.rc238440201@nixpkgs.nixlore.dev>
In-Reply-To: <51398.rc238105291@nixpkgs.nixlore.dev>
References: <51398@nixpkgs.nixlore.dev> <51398.rc238105291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51398#discussion_r238440201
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

Either you write a `postPatch` hook that calls `patch` or add something like something like: `${src}/qemu-patches/patch-name.patch` to the patches list. Both should not have any problems with recursion.
