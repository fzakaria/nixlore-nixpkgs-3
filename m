From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree: don't build with kernel 4.14
Date: Sun, 11 Mar 2018 14:09:41 +0000
Message-ID: <36802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36802
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot generate ORC metadata for CONFIG_UNWINDER_ORC=y, please install libelf-dev, libelf-devel or elfutils-libelf-devel.

Reproducible with kernel 4.14 and 4.15.

It builds with 4.4 and 4.9, but display-manager fails to start. That's probably due to my old crappy GPU.
```
[   21.022461] <3>[fglrx:firegl_init_device_list] *ERROR* No supported display adapters were found
[   21.022463] <3>[fglrx:firegl_init_module] *ERROR* firegl_init_devices failed
```
rebuild:
```
make[1]: Entering directory '/nix/store/l6y1zslmx3637ylm3pw1shwhpizlgc4h-linux-4.14.24-dev/lib/modules/4.14.24/build'
checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking minix/config.h usability... no
checking minix/config.h presence... no
checking for minix/config.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking for gcc option to accept ISO C99... none needed
checking whether __clang__ is declared... no
checking whether __INTEL_COMPILER is declared... no
checking whether __SUNPRO_C is declared... no
checking for pkg-config... /nix/store/340wmknqs4by554nwpg3hcr52lshqdj2-pkg-config-0.29.2/bin/pkg-config
checking pkg-config is at least version 0.9.0... yes
checking build system type... x86_64-unknown-linux-gnu
checking host system type... x86_64-unknown-linux-gnu
checking for a sed that does not truncate output... /nix/store/navldm477k3ar6cy0zlw9rk43i459g69-gnused-4.4/bin/sed
checking if gcc supports -Werror=unknown-warning-option... no
checking if gcc supports -Werror=unused-command-line-argument... no
checking if gcc supports -Wall... yes
checking if gcc supports -Wpointer-arith... yes
checking if gcc supports -Wmissing-declarations... yes
checking if gcc supports -Wformat=2... yes
/nix/store/l6y1zslmx3637ylm3pw1shwhpizlgc4h-linux-4.14.24-dev/lib/modules/4.14.24/source/Makefile:943: *** "Cannot generate ORC metadata for CONFIG_UNWINDER_ORC=y, please install libelf-dev, libelf-devel or elfutils-libelf-devel".  Stop.
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/l6y1zslmx3637ylm3pw1shwhpizlgc4h-linux-4.14.24-dev/lib/modules/4.14.24/build'
make: *** [Makefile:88: kmod_build] Error 2
+ exitHandler
+ exitCode=2
+ set +e
+ '[' -n '' ']'
+ ((  2 != 0  ))
+ runHook failureHook
++ shopt -po nounset
+ local 'oldOpts=set +o nounset'
+ set -u
+ local hookName=failureHook
+ shift
+ local 'hooksSlice=failureHooks[@]'
+ local hook
+ for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
+ _eval '_callImplicitHook 0 failureHook'
++ type -t '_callImplicitHook 0 failureHook'
+ '[' '' = function ']'
+ set +u
+ eval '_callImplicitHook 0 failureHook'
++ _callImplicitHook 0 failureHook
++ set -u
++ local def=0
++ local hookName=failureHook
++ case "$(type -t "$hookName")" in
+++ type -t failureHook
++ '[' -z '' ']'
++ return 0
+ set -u
+ eval 'set +o nounset'
++ set +o nounset
+ return 0
+ '[' -n '' ']'
+ exit 2
builder for '/nix/store/s29c7zz6nbcxb5b6q42ilb4xfmll24vv-ati-drivers-15.12-4.14.24.drv' failed with exit code 2
cannot build derivation '/nix/store/xm4m3psy15kqwav0w8wcl08kgbnxy0jb-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3p8zad1fj69rips26bsc1akn5s8vbljq-kernel-modules.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yl7qzmylzlcibyakjxs4ip6jw42xjdi5-opengl-drivers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yq6kz0230yl74hms4mm4j4gg3xlbn29j-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dd1qa0ykskxkjp359xpr6sys8j5czm9x-nixos-system-dc7800-18.03pre130932.cc4677c36ee.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dd1qa0ykskxkjp359xpr6sys8j5czm9x-nixos-system-dc7800-18.03pre130932.cc4677c36ee.drv' failed
```
### Steps to reproduce
```
  services.xserver.videoDrivers = [ "ati_unfree" ];
  nixpkgs.config.allowUnfree = true;
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.24, NixOS, 18.03pre130932.cc4677c36ee (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36802
