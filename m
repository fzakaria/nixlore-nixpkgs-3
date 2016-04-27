From: "bsx" <bsx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc-5.3.0-lib contains 32 bit libs in lib64 and breaks buildFHSUserEnv/buildFHSChrootEnv
Date: Wed, 27 Apr 2016 16:41:14 +0000
Message-ID: <15033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15033
X-GitHub-Login: bsx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The 32bit version of the `gcc-5.3.0-lib` package has its libs (in particular `libstdc++.so`) in `lib64` instead of `lib32` which seems to confuse `buildFHSUserEnv` as the 32bit `libstdc++.so` is now in `/usr/lib64` instead of the 64bit version.
This also breaks the Steam environment.
### Steps to reproduce
1. create a simple FHS environment e.g. with the following snippet:
```
{ pkgs ? import <nixpkgs> {} }:

let fhs = pkgs.buildFHSUserEnv {
  name = "my-env";
  targetPkgs = pkgs: with pkgs;
    [ 
    file
    ];
  runScript = "bash";
  profile = ''
  '';
};
in pkgs.stdenv.mkDerivation {
  name = "my-env-shell";
  nativeBuildInputs = [ fhs ];
  shellHook = "exec my-env";
}
```
1. run `nix-shell` to assemble environment
2. check `ldd /usr/lib64/libstdc++.so`:
```
    linux-gate.so.1 (0xf7756000)
    libm.so.6 => /usr/lib32/libm.so.6 (0xf758e000)
    libc.so.6 => /usr/lib32/libc.so.6 (0xf73db000)
    /nix/store/yhzg6hrvaxd2wvvfadfdzd7vgwgwzikz-glibc-multi-2.23/lib/32/ld-linux.so.2 (0x565c8000)
    libgcc_s.so.1 => /usr/lib/libgcc_s.so.1 (0xf73c1000)
```
1. check `file -L /usr/lib64/libstdc++.so`:
```
/usr/lib64/libstdc++.so: ELF 32-bit LSB shared object, Intel 80386, version 1 (GNU/Linux), dynamically linked, stripped
```
1. Futher examination of the packages in `/nix/store` reveals:
```
% file *gcc*lib*/lib64/*.so.* | grep ELF
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libasan.so.2.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libatomic.so.1.1.0:                  ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libcc1.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libcilkrts.so.5.0.0:                 ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libgcc_s.so.1:                       ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libgomp-plugin-host_nonshm.so.1.0.0: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libgomp.so.1.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libitm.so.1.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/liblsan.so.0.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libquadmath.so.0.0.0:                ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libssp.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libstdc++.so.6.0.21:                 ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libtsan.so.0.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libubsan.so.0.0.0:                   ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
f69rq0mmyp5mycgr6h8x0l252vgmq5vd-gcc-5.3.0-lib/lib64/libvtv.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libasan.so.2.0.0:                    ELF 32-bit LSB shared object, Intel 80386, version 1 (GNU/Linux), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libatomic.so.1.1.0:                  ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libcc1.so.0.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libcilkrts.so.5.0.0:                 ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libgcc_s.so.1:                       ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libgomp-plugin-host_nonshm.so.1.0.0: ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libgomp.so.1.0.0:                    ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libitm.so.1.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libquadmath.so.0.0.0:                ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libssp.so.0.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libstdc++.so.6.0.21:                 ELF 32-bit LSB shared object, Intel 80386, version 1 (GNU/Linux), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libubsan.so.0.0.0:                   ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
glmn449wcpbfb1d7bp95fhlnav13w4q9-gcc-5.3.0-lib/lib64/libvtv.so.0.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libasan.so.2.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libatomic.so.1.1.0:                  ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libcc1.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libcilkrts.so.5.0.0:                 ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libgcc_s.so.1:                       ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, not stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libgomp-plugin-host_nonshm.so.1.0.0: ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libgomp.so.1.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libitm.so.1.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/liblsan.so.0.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libquadmath.so.0.0.0:                ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libssp.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libstdc++.so.6.0.21:                 ELF 64-bit LSB shared object, x86-64, version 1 (GNU/Linux), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libtsan.so.0.0.0:                    ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libubsan.so.0.0.0:                   ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
kxac9yv62zff2pj6k1j4d6hiz8jdi2f3-gcc-5.3.0-lib/lib64/libvtv.so.0.0.0:                     ELF 64-bit LSB shared object, x86-64, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libasan.so.2.0.0:                    ELF 32-bit LSB shared object, Intel 80386, version 1 (GNU/Linux), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libatomic.so.1.1.0:                  ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libcilkrts.so.5.0.0:                 ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libgcc_s.so.1:                       ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, not stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libgomp-plugin-host_nonshm.so.1.0.0: ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libgomp.so.1.0.0:                    ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libitm.so.1.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libssp.so.0.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libstdc++.so.6.0.21:                 ELF 32-bit LSB shared object, Intel 80386, version 1 (GNU/Linux), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libubsan.so.0.0.0:                   ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
vf2ss51csfh9k8zv9vrkf4hbxb5w0k41-gcc-5.3.0-lib/lib64/libvtv.so.0.0.0:                     ELF 32-bit LSB shared object, Intel 80386, version 1 (SYSV), dynamically linked, stripped
```
## Technical details
- System: NixOS 16.09pre82105.7465bcd (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: "16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15033
