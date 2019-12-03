From: "mudrii" <mudrii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Latest update failure make[3]: *** [/build/kernel/Kbuild:181: module_symvers_sanity_check] Error 1
Date: Tue, 03 Dec 2019 03:39:44 +0000
Message-ID: <74890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74890
X-GitHub-Login: mudrii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Error during a system update
```sh
...
..
.
./NVIDIA_Changelog
./libnvidia-opticalflow.so.435.21
./libglxserver_nvidia.so.435.21
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1566742269 of file ./nvidia-bug-report.sh
patching sources
configuring
no configure script, doing nothing
building
Building linux driver against kernel: /nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev
make[1]: Entering directory '/nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev/lib/modules/5.4.1/source'
make[2]: Entering directory '/nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev/lib/modules/5.4.1/build'
The Module.symvers file is missing, or does not contain any
symbols exported from the kernel. This could cause the NVIDIA
kernel modules to be built against a configuration that does
not accurately reflect the actual target kernel.
The Module.symvers file check can be disabled by setting the
environment variable IGNORE_MISSING_MODULE_SYMVERS to 1.
make[3]: *** [/build/kernel/Kbuild:181: module_symvers_sanity_check] Error 1
make[3]: *** Waiting for unfinished jobs....
make[2]: *** [/nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev/lib/modules/5.4.1/source/Makefile:1652: /build/kernel] Error 2
make[2]: Leaving directory '/nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev/lib/modules/5.4.1/build'
make[1]: *** [Makefile:179: sub-make] Error 2
make[1]: Leaving directory '/nix/store/wjclfa70y2dcavx9pwg3ndqs2vk36iya-linux-5.4.1-dev/lib/modules/5.4.1/source'
make: *** [Makefile:81: modules] Error 2
builder for '/nix/store/5j3phdwbhnz0f0l2792vz8wwkmbmkj62-nvidia-x11-435.21-5.4.1.drv' failed with exit code 2
cannot build derivation '/nix/store/a10qw36064d997832046hndfrrskjv2q-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jg6w62mzax2lys4dnmr8drwnj9agzjph-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6c1b2xbmxmvdns76ib29n2vrg66qqlmd-linux-5.4.1-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dsppakl77dg850pz0bxs8pj5apv25sf3-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wb3g21zzhscp39xmpxr6hx0bxlafimvh-nixos-system-lenovo-nixos-19.09.1471.d387c2dd552.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wb3g21zzhscp39xmpxr6hx0bxlafimvh-nixos-system-lenovo-nixos-19.09.1471.d387c2dd552.drv' failed
```
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. nix-channel --update ; nixos-rebuild switch

**Expected behavior**
Update the NixOs

**Additional context**
Normal update no changes to configuration.nix

**Metadata**
```sh
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.13, NixOS, 19.09.1457.dae3575cee5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"home-manager, nixos-19.09.1471.d387c2dd552, unstable-20.03pre203904.bb1013511e1"`
 - channels(mudrii): `"home-manager, unstable-20.03pre196836.1c40ee6fc44"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/74890
