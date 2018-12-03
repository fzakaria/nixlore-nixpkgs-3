From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] afl-qemu: update to qemu 2.10.0, as specified by afl 2.52b
Date: Mon, 03 Dec 2018 21:36:05 +0000
Message-ID: <51398.rc238446450@nixpkgs.nixlore.dev>
In-Reply-To: <51398.rc238105291@nixpkgs.nixlore.dev>
References: <51398@nixpkgs.nixlore.dev> <51398.rc238105291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51398#discussion_r238446450
X-GitHub-Login: risicle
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

It's not the qemu source the patches live in, but the afl source. _This_ qemu is a dependency of afl, and to ensure the correct pairing of versions, I'll have to take that afl package (or at least its src file) as an argument to this function to be able to access it, hence my worry about recursion. It should be possible but will require some jiggery pokery.
