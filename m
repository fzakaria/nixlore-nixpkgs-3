From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Updating Raspberry Pi 3 on unstable channel fails with assembler errors trying to compile the kernel (aarch64)
Date: Sat, 30 Nov 2019 19:23:26 +0000
Message-ID: <74744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74744
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `nixos-rebuild switch --upgrade` on rpi3 leads to compiling the kernel which fails. Here is the partial log:

```
$ nix-store --read-log /nix/store/4sg3mwn19561m86c568iknh3bfqcjp03-linux-5.4.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/476gpxsc3h1v6qhfxf706n85llc6l5km-linux-5.4.tar.xz
source root is linux-5.4
setting SOURCE_DATE_EPOCH to timestamp 1574641921 of file linux-5.4/virt/lib/irqbypass.c
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
stripping FHS paths in `./certs/Makefile'...
...
make[1]: Leaving directory '/build/linux-5.4/build'
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j4 -l4 SHELL=/nix/store/bk9y5mzvj50snn0kr02k9fw6pffmz9z6-bash-4.4-p23/bin/bash O=\$\(buildRoot\) CC=/nix/store/nalgbdpjmhizap3sp1q3lqinisifld
l9-gcc-wrapper-8.3.0/bin/cc HOSTCC=/nix/store/nalgbdpjmhizap3sp1q3lqinisifldl9-gcc-wrapper-8.3.0/bin/cc ARCH=arm64 KBUILD_BUILD_VERSION=1-NixOS Image vmlin
ux modules KBUILD_BUILD_TIMESTAMP=Mon\ Nov\ 25\ 00:32:01\ UTC\ 2019
  GEN     Makefile
...
  CC [M]  crypto/aegis128-neon-inner.o
  CC      drivers/acpi/acpica/dsopcode.o
  CC      drivers/acpi/acpica/dspkginit.o
/build/ccWbaIVS.s: Assembler messages:
/build/ccWbaIVS.s:50: Error: selected processor does not support `aese v7.16b,v1.16b'
/build/ccWbaIVS.s:51: Error: selected processor does not support `aesmc v7.16b,v7.16b'
/build/ccWbaIVS.s:54: Error: selected processor does not support `aese v8.16b,v1.16b'
/build/ccWbaIVS.s:55: Error: selected processor does not support `aesmc v8.16b,v8.16b'
/build/ccWbaIVS.s:62: Error: selected processor does not support `aese v15.16b,v1.16b'
...
/build/ccWbaIVS.s:1663: Error: selected processor does not support `aesmc v0.16b,v0.16b'
make[2]: *** [../scripts/Makefile.build:266: crypto/aegis128-neon-inner.o] Error 1
make[1]: *** [/build/linux-5.4/Makefile:1652: crypto] Error 2
make[1]: *** Waiting for unfinished jobs....
....
```
**To Reproduce**
Steps to reproduce the behavior:
1. Rpi3 on unstable channel
2. `nixos-rebuild switch --upgrade`

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
 - system: `"aarch64-linux"`
 - host os: `Linux 5.2.9, NixOS, 19.09pre190687.3f4144c30a6 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-20.03pre203172.0ee0489d42e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: linux
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74744
