From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Sat, 19 Dec 2026 21:38:08 +0000
Message-ID: <601905.rc4990060132@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4989171232@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4989171232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4990060132
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix b/pkgs/by-name/bc/bcachefs-tools/kernel-module.nix
> @@ -16,40 +16,27 @@ stdenv.mkDerivation {
> [...]
> -
>    enableParallelBuilding = true;
>  
>    makeFlags = kernelModuleMakeFlags ++ [
>      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
>      "INSTALL_MOD_PATH=${placeholder "out"}"
>      "RUST_LIB_SRC=${rustPlatform.rustLibSrc}"
> +    "KRUSTFLAGS=--remap-path-prefix=${rustPlatform.rustLibSrc}/=/rust-lib-src/"

It's not because [Nixpkgs' gcc uppercases hashes to break references](https://github.com/NixOS/nixpkgs/blob/87cf3eef1f9d85041ef17a2918c95b2564493696/pkgs/development/compilers/gcc/ng/common/gcc/mangle-NIX_STORE-in-__FILE__.patch).

Those strings were already there before this PR (using `linuxPackages_latest` to test this compared to `linuxPackages_testing` above because bcachefs 1.39.7 doesn't build for Linux 7.4-rc7):
```sh
$ xz -d $(nix-build -A linuxPackages_latest.bcachefs)/lib/modules/7.3.9/updates/src/fs/bcachefs/bcachefs.ko.xz -c | strings | grep \/nix\/store
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/rhashtable.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/rhashtable.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/srcu.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/rhashtable.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/srcu.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/rhashtable.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/bvec.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/ucopysize.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/srcu.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/quota.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/ucopysize.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/generic-radix-tree.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/file_ref.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/bvec.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/bio.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/rhashtable.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/fsnotify.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/ucopysize.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/highmem.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/highmem.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/bio.h
/nix/store/3JF8R7V1YLQLP8JF8IYS9Y3Z4QY2DV24-linux-7.3.9-dev/lib/modules/7.3.9/source/include/linux/pagemap.h
```

Before, they probably came from all of the object files compiled from C code. Now, they only come from the `extern.o` that contains the wrappers for Rust to be able to call C static inline functions.

Some other modules also have this. For example, I found the same strings in `openrazer`.

Adding `KCPPFLAGS+=-fmacro-prefix-map=${kernel.dev}=/kernel/` removes the strings but I feel like this should go in common code instead like `kernelModuleMakeFlags`. What do you think?
