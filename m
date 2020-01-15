From: "casept" <casept@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MIPS cross compiler fails to build
Date: Wed, 15 Jan 2020 07:18:51 +0000
Message-ID: <77732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77732
X-GitHub-Login: casept
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to build a cross toolchain for target `mipsel-unknown-linux-gnu` fails with a GCC build error.

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to build the following `nix-shell` derivation (on the unstable nixpkgs channel):
```
with import <nixpkgs> {
  crossSystem = {
    config = "mipsel-unknown-linux-gnu";
    bigEndian = false;
    arch = "mipsel";
    float = "soft";
    libc = "glibc";
  };
};


mkShell {
  buildInputs = [ ]; # your dependencies here
}
```
2. Observe build failure

**Expected behavior**
Cross toolchain building properly.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
The cross toolchain for `aarch64-unknown-linux-gnu` target builds and works fine. Other targets not tested.

The build fails with the following error:
```
checking build system type... x86_64-unknown-linux-gnu
checking host system type... mipsel-unknown-linux-gnu
checking for --enable-version-specific-runtime-libs... no
checking for a BSD-compatible install... /nix/store/lignp8sr30qrgl1kp0xvbc7x89syyzp0-coreutils-8.31/bin/install -c
checking for gawk... gawk
checking for mipsel-unknown-linux-gnu-ar... mipsel-unknown-linux-gnu-ar
checking for mipsel-unknown-linux-gnu-lipo... mipsel-unknown-linux-gnu-lipo
checking for mipsel-unknown-linux-gnu-nm... /build/build/./gcc/nm
checking for mipsel-unknown-linux-gnu-ranlib... mipsel-unknown-linux-gnu-ranlib
checking for mipsel-unknown-linux-gnu-strip... mipsel-unknown-linux-gnu-strip
checking whether ln -s works... yes
checking for mipsel-unknown-linux-gnu-gcc... /build/build/./gcc/xgcc -B/build/build/./gcc/
checking for suffix of object files... configure: error: in `/build/build/mipsel-unknown-linux-gnu/libgcc':
configure: error: cannot compute suffix of object files: cannot compile
See `config.log' for more details
make[1]: *** [Makefile:11197: configure-target-libgcc] Error 1

....................
<A bunch of irrelevant compiler output>
...................

make: *** [Makefile:936: all] Error 2
builder for '/nix/store/prb5k2lbdnvm8nga6nm951plzdghgypl-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/pd9284f0lgsnbcj6m72mzhrvc39bky0z-mipsel-unknown-linux-gnu-stage-static-gcc-debug-wrapper-9.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7f8z93al59aql11x2298m4fg8z8k469-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h301400bpv0jqfzl8sibn9d0y3c3kn3f-glibc-2.27-mipsel-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qkandg75knybn14wn305fcdc7rkfqqvx-mipsel-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1x999zbqmfzjwks616z0blzv78j59dhr-stdenv-linux.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1x999zbqmfzjwks616z0blzv78j59dhr-stdenv-linux.drv' failed
make: *** [Makefile:936: all] Error 2
builder for '/nix/store/prb5k2lbdnvm8nga6nm951plzdghgypl-mipsel-unknown-linux-gnu-stage-static-gcc-debug-9.2.0.drv' failed with exit code 2
cannot build derivation '/nix/store/pd9284f0lgsnbcj6m72mzhrvc39bky0z-mipsel-unknown-linux-gnu-stage-static-gcc-debug-wrapper-9.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s7f8z93al59aql11x2298m4fg8z8k469-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h301400bpv0jqfzl8sibn9d0y3c3kn3f-glibc-2.27-mipsel-unknown-linux-gnu.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qkandg75knybn14wn305fcdc7rkfqqvx-mipsel-unknown-linux-gnu-stage-final-gcc-debug-wrapper-9.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1x999zbqmfzjwks616z0blzv78j59dhr-stdenv-linux.drv': 1 dependencies couldn't be built
error: build of '/nix/store/1x999zbqmfzjwks616z0blzv78j59dhr-stdenv-linux.drv' failed
```
**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.93, NixOS, 20.03pre209091.100012e55bc (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre209091.100012e55bc, nixos-hardware"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77732
