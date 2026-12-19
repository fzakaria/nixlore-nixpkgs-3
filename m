From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bcachefs-tools: 1.39.7 -> 1.40.2
Date: Sat, 19 Dec 2026 18:47:08 +0000
Message-ID: <601905.rc4989413514@nixpkgs.nixlore.dev>
In-Reply-To: <601905.rc4989171232@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev> <601905.rc4989171232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905#discussion_r4989413514
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219184708.HADLqwTkfFauneVzug7wwxAaoE_Ksy-zgHP2N4uaOjk@z>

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

Before making it a `+=`:
```console
$ xz -d $(nix-build -A linuxPackages_testing.bcachefs)/lib/modules/7.4.0-rc7/updates/src/fs/bcachefs/bcachefs.ko.xz -c | strings | grep \/nix\/store
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/highmem.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/srcu.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/quota.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/fs.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/fsnotify.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/pagemap.h
```

After:
```console
$ xz -d $(nix-build -A linuxPackages_testing.bcachefs)/lib/modules/7.4.0-rc7/updates/src/fs/bcachefs/bcachefs.ko.xz -c | strings | grep \/nix\/store
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/highmem.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/srcu.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/quota.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/fs.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/fsnotify.h
/nix/store/1J8GWQ65YRRGGWZC6A4I7WDA9AMRCLNZ-linux-7.4-rc7-dev/lib/modules/7.4.0-rc7/source/include/linux/pagemap.h
```

It turns out this didn't actually reintroduce a reference to `${kernel.dev}`, probably because bcachefs also started vendoring its copy of the `kernel` crate.

But I still agree that it's better for correctness. I've pushed the change.
