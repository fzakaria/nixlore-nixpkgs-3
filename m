From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve device-tree overlay support
Date: Fri, 25 Sep 2020 07:54:30 +0000
Message-ID: <79370.c698782513@nixpkgs.nixlore.dev>
In-Reply-To: <79370@nixpkgs.nixlore.dev>
References: <79370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79370#issuecomment-698782513
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sorki I'm trying to build with that overlay using `nixpkgs.crossSystem.system = "aarch64-linux"`, but it seems `dtbs-with-symbols-aarch64-*` fails to build with `gcc: error: unrecognized command line option '-mlittle-endian'` (see below). Do you use armv7l-linux in the configuration you linked? Does this derivation only build for a set of supported archs?

I also have a aarch64-linux cross-compilation in progress via binfmt, but it's taking ages to build on my local system. I don't know if it works yet, but it did not stumble upon the error mentioned above.

---

```
these derivations will be built:
  /nix/store/lwc5gw8grp40cchv5xvq01602v0m7yp6-dtbs-with-symbols-aarch64-unknown-linux-gnu.drv
  /nix/store/nh3dk24r1hyv6ma5k016zs8hphw6vvs0-dtbs-filtered.drv
  /nix/store/fpf45n6g6wq78ngvzlqmxh59b0wn1p6l-device-tree-overlays.drv
  /nix/store/r7vr2w4k243v9vkg4y8faskz373h10jn-nixos-system-nixos-21.03pre-git.drv
  /nix/store/3lbafcis8zabrwf9mqb2ffv6yaiw4s8i-closure-info.drv
  /nix/store/mjlbs80iy0abn5psxhcvyn22ffvr8bvm-ext4-fs.img.zst-aarch64-unknown-linux-gnu.drv
  /nix/store/jj6r2kjspl95z939spwc4b3wqncp36h8-nixos-sd-image-21.03pre-git-aarch64-linux.img-aarch64-unknown-linux-gnu.drv
[...]
  WRAP    arch/arm64/include/generated/asm/trace_clock.h
  WRAP    arch/arm64/include/generated/asm/unaligned.h
  WRAP    arch/arm64/include/generated/asm/user.h
  WRAP    arch/arm64/include/generated/asm/vga.h
  WRAP    arch/arm64/include/generated/asm/xor.h
  UPD     include/generated/uapi/linux/version.h
  UPD     include/generated/utsrelease.h
  CC      kernel/bounds.s
gcc: error: unrecognized command line option '-mlittle-endian'
make[1]: *** [Kbuild:21: kernel/bounds.s] Error 1
make: *** [Makefile:1103: prepare0] Error 2
builder for '/nix/store/lwc5gw8grp40cchv5xvq01602v0m7yp6-dtbs-with-symbols-aarch64-unknown-linux-gnu.drv' failed with exit code 2
error: build of '/nix/store/lwc5gw8grp40cchv5xvq01602v0m7yp6-dtbs-with-symbols-aarch64-unknown-linux-gnu.drv' on 'ssh://builder@tmplt.dev' failed: builder for '/nix/store/lwc5gw8grp40cchv5xvq01602v0m7yp6-dtbs-with-symbols-aarch64-unknown-linux-gnu.drv' failed with exit code 2
builder for '/nix/store/lwc5gw8grp40cchv5xvq01602v0m7yp6-dtbs-with-symbols-aarch64-unknown-linux-gnu.drv' failed with exit code 1
cannot build derivation '/nix/store/nh3dk24r1hyv6ma5k016zs8hphw6vvs0-dtbs-filtered.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fpf45n6g6wq78ngvzlqmxh59b0wn1p6l-device-tree-overlays.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r7vr2w4k243v9vkg4y8faskz373h10jn-nixos-system-nixos-21.03pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3lbafcis8zabrwf9mqb2ffv6yaiw4s8i-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mjlbs80iy0abn5psxhcvyn22ffvr8bvm-ext4-fs.img.zst-aarch64-unknown-linux-gnu.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/jj6r2kjspl95z939spwc4b3wqncp36h8-nixos-sd-image-21.03pre-git-aarch64-linux.img-aarch64-unknown-linux-gnu.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jj6r2kjspl95z939spwc4b3wqncp36h8-nixos-sd-image-21.03pre-git-aarch64-linux.img-aarch64-unknown-linux-gnu.drv' failed
```
