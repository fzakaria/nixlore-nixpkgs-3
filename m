From: "Peter Kolloch" <info@eigenvalue.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.systems: set rust.platform.target-has-atomic as rustc does
Date: Sat, 19 Dec 2026 16:33:02 +0000
Message-ID: <604722.patch.bf42a8560e84@nixpkgs.nixlore.dev>
In-Reply-To: <604722@nixpkgs.nixlore.dev>
References: <604722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604722/commits/bf42a8560e8496991cb572d1437a9a0d771c127a
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 lib/systems/default.nix                 |  30 +++
 lib/systems/rustc-target-has-atomic.nix | 324 ++++++++++++++++++++++++
 lib/tests/systems.nix                   |  87 +++++++
 3 files changed, 441 insertions(+)
 create mode 100644 lib/systems/rustc-target-has-atomic.nix

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d8e0fcba1d4a..063eab392ca1 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -9,6 +9,7 @@ let
     isList
     mapAttrs
     optional
+    optionals
     optionalString
     removeSuffix
     replaceString
@@ -28,6 +29,7 @@ let
   examples = import ./examples.nix { inherit lib; };
   architectures = import ./architectures.nix { inherit lib; };
   rustc-target-env = import ./rustc-target-env.nix;
+  rustc-target-has-atomic = import ./rustc-target-has-atomic.nix;
 
   /**
     Elaborated systems contain functions, which means that they don't satisfy
@@ -480,6 +482,34 @@ let
                 else
                   "";
 
+              # https://doc.rust-lang.org/reference/conditional-compilation.html#target_has_atomic
+              # The values of `target_has_atomic`, e.g. [ "8" "16" "32" "64" "ptr" ].
+              # For a custom target spec, derive them from its atomic widths as
+              # rustc does. Look up built-in targets in rustc's table; other
+              # triples get none.
+              target-has-atomic =
+                let
+                  spec = final.rust.platform;
+                  pointerWidth = lib.toIntBase10 (toString (spec.target-pointer-width or final.parsed.cpu.bits));
+                  minWidth = spec.min-atomic-width or 8;
+                  maxWidth = spec.max-atomic-width or pointerWidth;
+                  widths = lib.filter (width: width >= minWidth && width <= maxWidth) [
+                    8
+                    16
+                    32
+                    64
+                    128
+                  ];
+                in
+                if lib.hasSuffix ".json" (toString final.rust.rustcTargetSpec) then
+                  optionals (spec.atomic-cas or true) (
+                    map toString widths ++ optional (lib.elem pointerWidth widths) "ptr"
+                  )
+                else if rustc-target-has-atomic ? ${final.rust.rustcTargetSpec} then
+                  lib.splitString "," rustc-target-has-atomic.${final.rust.rustcTargetSpec}
+                else
+                  [ ];
+
               # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
               os =
                 if rust ? platform then
diff --git a/lib/systems/rustc-target-has-atomic.nix b/lib/systems/rustc-target-has-atomic.nix
new file mode 100644
index 000000000000..df3aa6e8215c
--- /dev/null
+++ b/lib/systems/rustc-target-has-atomic.nix
@@ -0,0 +1,324 @@
+# As of rustc 1.99.1. Targets without `target_has_atomic` values are omitted.
+#
+# Generation script:
+# #!/bin/bash
+# rustc --print target-list | while read -r target ; do
+#     atomic=$(rustc --print cfg --target "$target" | sed -n 's/^target_has_atomic="\(.*\)"$/\1/p' | sort -V | paste -sd , -)
+#     [[ -z "$atomic" ]] && continue
+#     [[ "$target" =~ ^[A-Za-z_][A-Za-z0-9_-]*$ ]] || target="\"$target\""
+#     printf '  %s = "%s";\n' "$target" "$atomic"
+# done
+{
+  aarch64-apple-darwin = "8,16,32,64,128,ptr";
+  aarch64-apple-ios = "8,16,32,64,128,ptr";
+  aarch64-apple-ios-macabi = "8,16,32,64,128,ptr";
+  aarch64-apple-ios-sim = "8,16,32,64,128,ptr";
+  aarch64-apple-tvos = "8,16,32,64,128,ptr";
+  aarch64-apple-tvos-sim = "8,16,32,64,128,ptr";
+  aarch64-apple-visionos = "8,16,32,64,128,ptr";
+  aarch64-apple-visionos-sim = "8,16,32,64,128,ptr";
+  aarch64-apple-watchos = "8,16,32,64,128,ptr";
+  aarch64-apple-watchos-sim = "8,16,32,64,128,ptr";
+  aarch64-kmc-solid_asp3 = "8,16,32,64,128,ptr";
+  aarch64-linux-android = "8,16,32,64,128,ptr";
+  aarch64-nintendo-switch-freestanding = "8,16,32,64,128,ptr";
+  aarch64-oe-linux-gnu = "8,16,32,64,128,ptr";
+  aarch64-pc-windows-gnullvm = "8,16,32,64,128,ptr";
+  aarch64-pc-windows-msvc = "8,16,32,64,128,ptr";
+  aarch64-unknown-freebsd = "8,16,32,64,128,ptr";
+  aarch64-unknown-fuchsia = "8,16,32,64,128,ptr";
+  aarch64-unknown-helenos = "8,16,32,64,128,ptr";
+  aarch64-unknown-hermit = "8,16,32,64,128,ptr";
+  aarch64-unknown-illumos = "8,16,32,64,128,ptr";
+  aarch64-unknown-l4re-uclibc = "8,16,32,64,128,ptr";
+  aarch64-unknown-linux-gnu = "8,16,32,64,128,ptr";
+  aarch64-unknown-linux-gnu_ilp32 = "8,16,32,64,128,ptr";
+  aarch64-unknown-linux-musl = "8,16,32,64,128,ptr";
+  aarch64-unknown-linux-ohos = "8,16,32,64,128,ptr";
+  aarch64-unknown-linux-pauthtest = "8,16,32,64,128,ptr";
+  aarch64-unknown-managarm-mlibc = "8,16,32,64,128,ptr";
+  aarch64-unknown-netbsd = "8,16,32,64,128,ptr";
+  aarch64-unknown-none = "8,16,32,64,128,ptr";
+  aarch64-unknown-none-softfloat = "8,16,32,64,128,ptr";
+  aarch64-unknown-nto-qnx700 = "8,16,32,64,128,ptr";
+  aarch64-unknown-nto-qnx710 = "8,16,32,64,128,ptr";
+  aarch64-unknown-nto-qnx710_iosock = "8,16,32,64,128,ptr";
+  aarch64-unknown-nuttx = "8,16,32,64,128,ptr";
+  aarch64-unknown-openbsd = "8,16,32,64,128,ptr";
+  aarch64-unknown-qnx = "8,16,32,64,128,ptr";
+  aarch64-unknown-redox = "8,16,32,64,128,ptr";
+  aarch64-unknown-teeos = "8,16,32,64,128,ptr";
+  aarch64-unknown-trusty = "8,16,32,64,128,ptr";
+  aarch64-unknown-uefi = "8,16,32,64,128,ptr";
+  aarch64-uwp-windows-msvc = "8,16,32,64,128,ptr";
+  aarch64-wrs-vxworks = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-hermit = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-linux-gnu = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-linux-gnu_ilp32 = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-linux-musl = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-netbsd = "8,16,32,64,128,ptr";
+  aarch64_be-unknown-none-softfloat = "8,16,32,64,128,ptr";
+  aarch64v8r-unknown-none = "8,16,32,64,128,ptr";
+  aarch64v8r-unknown-none-softfloat = "8,16,32,64,128,ptr";
+  amdgcn-amd-amdhsa = "8,16,32,64,ptr";
+  arm-linux-androideabi = "8,16,32,ptr";
+  arm-unknown-linux-gnueabi = "8,16,32,64,ptr";
+  arm-unknown-linux-gnueabihf = "8,16,32,64,ptr";
+  arm-unknown-linux-musleabi = "8,16,32,64,ptr";
+  arm-unknown-linux-musleabihf = "8,16,32,64,ptr";
+  arm64_32-apple-watchos = "8,16,32,64,128,ptr";
+  arm64e-apple-darwin = "8,16,32,64,128,ptr";
+  arm64e-apple-ios = "8,16,32,64,128,ptr";
+  arm64e-apple-tvos = "8,16,32,64,128,ptr";
+  arm64ec-pc-windows-msvc = "8,16,32,64,128,ptr";
+  armeb-unknown-linux-gnueabi = "8,16,32,64,ptr";
+  armebv7r-none-eabi = "8,16,32,64,ptr";
+  armebv7r-none-eabihf = "8,16,32,64,ptr";
+  armv4t-unknown-linux-gnueabi = "8,16,32,ptr";
+  armv5te-unknown-linux-gnueabi = "8,16,32,ptr";
+  armv5te-unknown-linux-musleabi = "8,16,32,ptr";
+  armv5te-unknown-linux-uclibceabi = "8,16,32,ptr";
+  armv6-none-eabi = "8,16,32,64,ptr";
+  armv6-none-eabihf = "8,16,32,64,ptr";
+  armv6-unknown-freebsd = "8,16,32,64,ptr";
+  armv6-unknown-netbsd-eabihf = "8,16,32,64,ptr";
+  armv6k-nintendo-3ds = "8,16,32,ptr";
+  armv7-linux-androideabi = "8,16,32,64,ptr";
+  armv7-oe-linux-gnueabihf = "8,16,32,64,ptr";
+  armv7-rtems-eabihf = "8,16,32,64,ptr";
+  armv7-sony-vita-newlibeabihf = "8,16,32,64,ptr";
+  armv7-unknown-freebsd = "8,16,32,64,ptr";
+  armv7-unknown-linux-gnueabi = "8,16,32,64,ptr";
+  armv7-unknown-linux-gnueabihf = "8,16,32,64,ptr";
+  armv7-unknown-linux-musleabi = "8,16,32,64,ptr";
+  armv7-unknown-linux-musleabihf = "8,16,32,64,ptr";
+  armv7-unknown-linux-ohos = "8,16,32,64,ptr";
+  armv7-unknown-linux-uclibceabi = "8,16,32,64,ptr";
+  armv7-unknown-linux-uclibceabihf = "8,16,32,64,ptr";
+  armv7-unknown-netbsd-eabihf = "8,16,32,64,ptr";
+  armv7-unknown-trusty = "8,16,32,64,ptr";
+  armv7-wrs-vxworks-eabihf = "8,16,32,64,ptr";
+  armv7a-kmc-solid_asp3-eabi = "8,16,32,64,ptr";
+  armv7a-kmc-solid_asp3-eabihf = "8,16,32,64,ptr";
+  armv7a-none-eabi = "8,16,32,64,ptr";
+  armv7a-none-eabihf = "8,16,32,64,ptr";
+  armv7a-nuttx-eabi = "8,16,32,64,ptr";
+  armv7a-nuttx-eabihf = "8,16,32,64,ptr";
+  armv7k-apple-watchos = "8,16,32,64,ptr";
+  armv7r-none-eabi = "8,16,32,64,ptr";
+  armv7r-none-eabihf = "8,16,32,64,ptr";
+  armv7s-apple-ios = "8,16,32,64,ptr";
+  armv8r-none-eabihf = "8,16,32,64,ptr";
+  csky-unknown-linux-gnuabiv2 = "8,16,32,ptr";
+  csky-unknown-linux-gnuabiv2hf = "8,16,32,ptr";
+  hexagon-unknown-linux-musl = "8,16,32,ptr";
+  hexagon-unknown-none-elf = "8,16,32,ptr";
+  hexagon-unknown-qurt = "8,16,32,ptr";
+  i386-apple-ios = "8,16,32,64,ptr";
+  i586-unknown-linux-gnu = "8,16,32,64,ptr";
+  i586-unknown-linux-musl = "8,16,32,64,ptr";
+  i586-unknown-netbsd = "8,16,32,64,ptr";
+  i586-unknown-redox = "8,16,32,64,ptr";
+  i686-apple-darwin = "8,16,32,64,ptr";
+  i686-linux-android = "8,16,32,64,ptr";
+  i686-oe-linux-gnu = "8,16,32,64,ptr";
+  i686-pc-nto-qnx700 = "8,16,32,64,ptr";
+  i686-pc-windows-gnu = "8,16,32,64,ptr";
+  i686-pc-windows-gnullvm = "8,16,32,64,ptr";
+  i686-pc-windows-msvc = "8,16,32,64,ptr";
+  i686-unknown-freebsd = "8,16,32,64,ptr";
+  i686-unknown-haiku = "8,16,32,64,ptr";
+  i686-unknown-helenos = "8,16,32,64,ptr";
+  i686-unknown-hurd-gnu = "8,16,32,64,ptr";
+  i686-unknown-linux-gnu = "8,16,32,64,ptr";
+  i686-unknown-linux-musl = "8,16,32,64,ptr";
+  i686-unknown-netbsd = "8,16,32,64,ptr";
+  i686-unknown-openbsd = "8,16,32,64,ptr";
+  i686-unknown-uefi = "8,16,32,64,ptr";
+  i686-uwp-windows-gnu = "8,16,32,64,ptr";
+  i686-uwp-windows-msvc = "8,16,32,64,ptr";
+  i686-win7-windows-gnu = "8,16,32,64,ptr";
+  i686-win7-windows-msvc = "8,16,32,64,ptr";
+  i686-wrs-vxworks = "8,16,32,64,ptr";
+  loongarch32-unknown-none = "8,16,32,ptr";
+  loongarch32-unknown-none-softfloat = "8,16,32,ptr";
+  loongarch64-unknown-linux-gnu = "8,16,32,64,ptr";
+  loongarch64-unknown-linux-musl = "8,16,32,64,ptr";
+  loongarch64-unknown-linux-ohos = "8,16,32,64,ptr";
+  loongarch64-unknown-none = "8,16,32,64,ptr";
+  loongarch64-unknown-none-softfloat = "8,16,32,64,ptr";
+  m68k-unknown-linux-gnu = "8,16,32,ptr";
+  m68k-unknown-none-elf = "8,16,32,ptr";
+  mips-mti-none-elf = "8,16,32,ptr";
+  mips-unknown-linux-gnu = "8,16,32,ptr";
+  mips-unknown-linux-musl = "8,16,32,ptr";
+  mips-unknown-linux-uclibc = "8,16,32,ptr";
+  mips64-openwrt-linux-musl = "8,16,32,64,ptr";
+  mips64-unknown-linux-gnuabi64 = "8,16,32,64,ptr";
+  mips64-unknown-linux-muslabi64 = "8,16,32,64,ptr";
+  mips64el-unknown-linux-gnuabi64 = "8,16,32,64,ptr";
+  mips64el-unknown-linux-muslabi64 = "8,16,32,64,ptr";
+  mipsel-mti-none-elf = "8,16,32,ptr";
+  mipsel-sony-psp = "8,16,32,ptr";
+  mipsel-unknown-linux-gnu = "8,16,32,ptr";
+  mipsel-unknown-linux-musl = "8,16,32,ptr";
+  mipsel-unknown-linux-uclibc = "8,16,32,ptr";
+  mipsel-unknown-netbsd = "8,16,32,ptr";
+  mipsel-unknown-none = "8,16,32,ptr";
+  mipsisa32r6-unknown-linux-gnu = "8,16,32,ptr";
+  mipsisa32r6el-unknown-linux-gnu = "8,16,32,ptr";
+  mipsisa64r6-unknown-linux-gnuabi64 = "8,16,32,64,ptr";
+  mipsisa64r6el-unknown-linux-gnuabi64 = "8,16,32,64,ptr";
+  nvptx64-nvidia-cuda = "8,16,32,64,ptr";
+  powerpc-unknown-freebsd = "8,16,32,ptr";
+  powerpc-unknown-helenos = "8,16,32,ptr";
+  powerpc-unknown-linux-gnu = "8,16,32,ptr";
+  powerpc-unknown-linux-gnuspe = "8,16,32,ptr";
+  powerpc-unknown-linux-musl = "8,16,32,ptr";
+  powerpc-unknown-linux-muslspe = "8,16,32,ptr";
+  powerpc-unknown-netbsd = "8,16,32,ptr";
+  powerpc-unknown-openbsd = "8,16,32,ptr";
+  powerpc-wrs-vxworks = "8,16,32,ptr";
+  powerpc-wrs-vxworks-spe = "8,16,32,ptr";
+  powerpc64-ibm-aix = "8,16,32,64,ptr";
+  powerpc64-unknown-freebsd = "8,16,32,64,ptr";
+  powerpc64-unknown-linux-gnu = "8,16,32,64,ptr";
+  powerpc64-unknown-linux-gnuelfv2 = "8,16,32,64,ptr";
+  powerpc64-unknown-linux-musl = "8,16,32,64,ptr";
+  powerpc64-unknown-openbsd = "8,16,32,64,ptr";
+  powerpc64-wrs-vxworks = "8,16,32,64,ptr";
+  powerpc64le-unknown-freebsd = "8,16,32,64,ptr";
+  powerpc64le-unknown-linux-gnu = "8,16,32,64,ptr";
+  powerpc64le-unknown-linux-musl = "8,16,32,64,ptr";
+  riscv32-wrs-vxworks = "8,16,32,ptr";
+  riscv32gc-unknown-linux-gnu = "8,16,32,ptr";
+  riscv32gc-unknown-linux-musl = "8,16,32,ptr";
+  riscv32im-risc0-zkvm-elf = "8,16,32,64,ptr";
+  riscv32ima-unknown-none-elf = "8,16,32,ptr";
+  riscv32imac-esp-espidf = "8,16,32,ptr";
+  riscv32imac-unknown-none-elf = "8,16,32,ptr";
+  riscv32imac-unknown-nuttx-elf = "8,16,32,ptr";
+  riscv32imac-unknown-xous-elf = "8,16,32,ptr";
+  riscv32imafc-esp-espidf = "8,16,32,ptr";
+  riscv32imafc-unknown-none-elf = "8,16,32,ptr";
+  riscv32imafc-unknown-nuttx-elf = "8,16,32,ptr";
+  riscv32imc-esp-espidf = "8,16,32,ptr";
+  riscv32imc-unknown-nuttx-elf = "8,16,32,ptr";
+  riscv64-linux-android = "8,16,32,64,ptr";
+  riscv64-oe-linux-gnu = "8,16,32,64,ptr";
+  riscv64-wrs-vxworks = "8,16,32,64,ptr";
+  riscv64a23-unknown-linux-gnu = "8,16,32,64,ptr";
+  riscv64gc-unknown-freebsd = "8,16,32,64,ptr";
+  riscv64gc-unknown-fuchsia = "8,16,32,64,ptr";
+  riscv64gc-unknown-hermit = "8,16,32,64,ptr";
+  riscv64gc-unknown-linux-gnu = "8,16,32,64,ptr";
+  riscv64gc-unknown-linux-musl = "8,16,32,64,ptr";
+  riscv64gc-unknown-managarm-mlibc = "8,16,32,64,ptr";
+  riscv64gc-unknown-netbsd = "8,16,32,64,ptr";
+  riscv64gc-unknown-none-elf = "8,16,32,64,ptr";
+  riscv64gc-unknown-nuttx-elf = "8,16,32,64,ptr";
+  riscv64gc-unknown-openbsd = "8,16,32,64,ptr";
+  riscv64gc-unknown-redox = "8,16,32,64,ptr";
+  riscv64imac-unknown-none-elf = "8,16,32,64,ptr";
+  riscv64imac-unknown-nuttx-elf = "8,16,32,64,ptr";
+  s390x-unknown-linux-gnu = "8,16,32,64,128,ptr";
+  s390x-unknown-linux-musl = "8,16,32,64,128,ptr";
+  s390x-unknown-none-softfloat = "8,16,32,64,128,ptr";
+  sparc-unknown-linux-gnu = "8,16,32,ptr";
+  sparc-unknown-none-elf = "8,16,32,ptr";
+  sparc64-unknown-helenos = "8,16,32,64,ptr";
+  sparc64-unknown-linux-gnu = "8,16,32,64,ptr";
+  sparc64-unknown-netbsd = "8,16,32,64,ptr";
+  sparc64-unknown-openbsd = "8,16,32,64,ptr";
+  sparcv9-sun-solaris = "8,16,32,64,ptr";
+  thumbv6-none-eabi = "8,16,32,ptr";
+  thumbv6m-nuttx-eabi = "8,16,32,ptr";
+  thumbv7a-none-eabi = "8,16,32,64,ptr";
+  thumbv7a-none-eabihf = "8,16,32,64,ptr";
+  thumbv7a-nuttx-eabi = "8,16,32,64,ptr";
+  thumbv7a-nuttx-eabihf = "8,16,32,64,ptr";
+  thumbv7a-pc-windows-msvc = "8,16,32,64,ptr";
+  thumbv7a-uwp-windows-msvc = "8,16,32,64,ptr";
+  thumbv7a-vex-v5 = "8,16,32,64,ptr";
+  thumbv7em-none-eabi = "8,16,32,ptr";
+  thumbv7em-none-eabihf = "8,16,32,ptr";
+  thumbv7em-nuttx-eabi = "8,16,32,ptr";
+  thumbv7em-nuttx-eabihf = "8,16,32,ptr";
+  thumbv7m-none-eabi = "8,16,32,ptr";
+  thumbv7m-nuttx-eabi = "8,16,32,ptr";
+  thumbv7neon-linux-androideabi = "8,16,32,64,ptr";
+  thumbv7neon-unknown-linux-gnueabihf = "8,16,32,64,ptr";
+  thumbv7neon-unknown-linux-musleabihf = "8,16,32,64,ptr";
+  thumbv7r-none-eabi = "8,16,32,64,ptr";
+  thumbv7r-none-eabihf = "8,16,32,64,ptr";
+  "thumbv8m.base-none-eabi" = "8,16,32,ptr";
+  "thumbv8m.base-nuttx-eabi" = "8,16,32,ptr";
+  "thumbv8m.main-none-eabi" = "8,16,32,ptr";
+  "thumbv8m.main-none-eabihf" = "8,16,32,ptr";
+  "thumbv8m.main-nuttx-eabi" = "8,16,32,ptr";
+  "thumbv8m.main-nuttx-eabihf" = "8,16,32,ptr";
+  thumbv8r-none-eabihf = "8,16,32,64,ptr";
+  wasm32-unknown-emscripten = "8,16,32,64,ptr";
+  wasm32-unknown-unknown = "8,16,32,64,ptr";
+  wasm32-wali-linux-musl = "8,16,32,64,ptr";
+  wasm32-wasip1 = "8,16,32,64,ptr";
+  wasm32-wasip1-threads = "8,16,32,64,ptr";
+  wasm32-wasip2 = "8,16,32,64,ptr";
+  wasm32-wasip3 = "8,16,32,64,ptr";
+  wasm32v1-none = "8,16,32,64,ptr";
+  wasm64-unknown-unknown = "8,16,32,64,ptr";
+  x86_64-apple-darwin = "8,16,32,64,128,ptr";
+  x86_64-apple-ios = "8,16,32,64,128,ptr";
+  x86_64-apple-ios-macabi = "8,16,32,64,128,ptr";
+  x86_64-apple-tvos = "8,16,32,64,128,ptr";
+  x86_64-apple-watchos-sim = "8,16,32,64,128,ptr";
+  x86_64-fortanix-unknown-sgx = "8,16,32,64,ptr";
+  x86_64-linux-android = "8,16,32,64,ptr";
+  x86_64-lynx-lynxos178 = "8,16,32,64,ptr";
+  x86_64-oe-linux-gnu = "8,16,32,64,ptr";
+  x86_64-pc-cygwin = "8,16,32,64,ptr";
+  x86_64-pc-nto-qnx710 = "8,16,32,64,ptr";
+  x86_64-pc-nto-qnx710_iosock = "8,16,32,64,ptr";
+  x86_64-pc-qnx = "8,16,32,64,ptr";
+  x86_64-pc-solaris = "8,16,32,64,ptr";
+  x86_64-pc-windows-gnu = "8,16,32,64,128,ptr";
+  x86_64-pc-windows-gnullvm = "8,16,32,64,128,ptr";
+  x86_64-pc-windows-msvc = "8,16,32,64,128,ptr";
+  x86_64-unikraft-linux-musl = "8,16,32,64,ptr";
+  x86_64-unknown-dragonfly = "8,16,32,64,ptr";
+  x86_64-unknown-freebsd = "8,16,32,64,ptr";
+  x86_64-unknown-fuchsia = "8,16,32,64,128,ptr";
+  x86_64-unknown-haiku = "8,16,32,64,ptr";
+  x86_64-unknown-helenos = "8,16,32,64,ptr";
+  x86_64-unknown-hermit = "8,16,32,64,ptr";
+  x86_64-unknown-hurd-gnu = "8,16,32,64,ptr";
+  x86_64-unknown-illumos = "8,16,32,64,ptr";
+  x86_64-unknown-l4re-uclibc = "8,16,32,64,ptr";
+  x86_64-unknown-linux-gnu = "8,16,32,64,ptr";
+  x86_64-unknown-linux-gnuasan = "8,16,32,64,ptr";
+  x86_64-unknown-linux-gnumsan = "8,16,32,64,ptr";
+  x86_64-unknown-linux-gnutsan = "8,16,32,64,ptr";
+  x86_64-unknown-linux-gnux32 = "8,16,32,64,ptr";
+  x86_64-unknown-linux-musl = "8,16,32,64,ptr";
+  x86_64-unknown-linux-none = "8,16,32,64,ptr";
+  x86_64-unknown-linux-ohos = "8,16,32,64,ptr";
+  x86_64-unknown-managarm-mlibc = "8,16,32,64,ptr";
+  x86_64-unknown-motor = "8,16,32,64,ptr";
+  x86_64-unknown-netbsd = "8,16,32,64,ptr";
+  x86_64-unknown-none = "8,16,32,64,ptr";
+  x86_64-unknown-openbsd = "8,16,32,64,ptr";
+  x86_64-unknown-redox = "8,16,32,64,ptr";
+  x86_64-unknown-trusty = "8,16,32,64,ptr";
+  x86_64-unknown-uefi = "8,16,32,64,ptr";
+  x86_64-uwp-windows-gnu = "8,16,32,64,128,ptr";
+  x86_64-uwp-windows-msvc = "8,16,32,64,128,ptr";
+  x86_64-win7-windows-gnu = "8,16,32,64,ptr";
+  x86_64-win7-windows-msvc = "8,16,32,64,ptr";
+  x86_64-wrs-vxworks = "8,16,32,64,ptr";
+  x86_64h-apple-darwin = "8,16,32,64,128,ptr";
+  xtensa-esp32-espidf = "8,16,32,ptr";
+  xtensa-esp32-none-elf = "8,16,32,ptr";
+  xtensa-esp32s2-espidf = "8,16,32,ptr";
+  xtensa-esp32s3-espidf = "8,16,32,ptr";
+  xtensa-esp32s3-none-elf = "8,16,32,ptr";
+}
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 2e3a82890f47..1ed7b949fb41 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -185,6 +185,93 @@ lib.runTests (
         );
       expected = false;
     };
+
+    test_rust_target_has_atomic_x86_64-linux = {
+      expr = (lib.systems.elaborate "x86_64-linux").rust.platform.target-has-atomic;
+      expected = [
+        "8"
+        "16"
+        "32"
+        "64"
+        "ptr"
+      ];
+    };
+    test_rust_target_has_atomic_aarch64-darwin = {
+      expr = (lib.systems.elaborate "aarch64-darwin").rust.platform.target-has-atomic;
+      expected = [
+        "8"
+        "16"
+        "32"
+        "64"
+        "128"
+        "ptr"
+      ];
+    };
+    test_rust_target_has_atomic_thumbv6m = {
+      expr =
+        (lib.systems.elaborate {
+          config = "arm-none-eabi";
+          rust.rustcTarget = "thumbv6m-none-eabi";
+        }).rust.platform.target-has-atomic;
+      expected = [ ];
+    };
+    test_rust_target_has_atomic_unknown_target = {
+      expr =
+        (lib.systems.elaborate {
+          config = "x86_64-unknown-linux-gnu";
+          rust.rustcTarget = "x86_64-unknown-not-a-rustc-target";
+        }).rust.platform.target-has-atomic;
+      expected = [ ];
+    };
+    # Like rustc, from the atomic widths of a custom target spec, with the
+    # pointer width as the default maximum.
+    test_rust_target_has_atomic_custom_spec = {
+      expr =
+        (lib.systems.elaborate {
+          config = "x86_64-unknown-linux-gnu";
+          rust.platform = {
+            arch = "x86_64";
+            os = "linux";
+            target-pointer-width = "64";
+            max-atomic-width = 32;
+          };
+        }).rust.platform.target-has-atomic;
+      expected = [
+        "8"
+        "16"
+        "32"
+      ];
+    };
+    test_rust_target_has_atomic_custom_spec_default = {
+      expr =
+        (lib.systems.elaborate {
+          config = "riscv32-unknown-none-elf";
+          rust.platform = {
+            arch = "riscv32";
+            os = "none";
+            target-pointer-width = 32;
+          };
+        }).rust.platform.target-has-atomic;
+      expected = [
+        "8"
+        "16"
+        "32"
+        "ptr"
+      ];
+    };
+    test_rust_target_has_atomic_custom_spec_without_cas = {
+      expr =
+        (lib.systems.elaborate {
+          config = "riscv32-unknown-none-elf";
+          rust.platform = {
+            arch = "riscv32";
+            os = "none";
+            target-pointer-width = "32";
+            atomic-cas = false;
+          };
+        }).rust.platform.target-has-atomic;
+      expected = [ ];
+    };
   }
   // {
     # equals.functionNames must list exactly the function-valued attrs of an
