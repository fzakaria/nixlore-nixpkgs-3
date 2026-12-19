From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: fix Nim CPU detection
Date: Sat, 19 Dec 2026 21:44:22 +0000
Message-ID: <604813.patch.81bf607f4913@nixpkgs.nixlore.dev>
In-Reply-To: <604813@nixpkgs.nixlore.dev>
References: <604813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604813/commits/81bf607f4913c5489535fd439bace560bb9b8612
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 lib/systems/default.nix | 52 ++++++++++++++++++++++++-----------------
 lib/tests/systems.nix   | 26 +++++++++++++++++++++
 2 files changed, 56 insertions(+), 22 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d8e0fcba1d4a..dea4f6521a9f 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -666,36 +666,44 @@ let
         };
 
         nim = {
-          # See these locations for a known list of cpu/os idntifeiers:
-          # - https://nim-lang.org/docs/system.html#hostCPU
-          # - https://nim-lang.org/docs/system.html#hostOS
+          # See https://github.com/nim-lang/Nim/blob/devel/compiler/platform.nim
           cpu =
             if final.isAarch32 then
               "arm"
-            else if final.isAarch64 then
+            else if final.isAarch64 && final.isLittleEndian then
               "arm64"
-            else if final.isAlpha then
-              "alpha"
-            else if final.isAvr then
-              "avr"
-            else if final.isMips && final.is32Bit then
-              "mips"
-            else if final.isMips && final.is64Bit then
-              "mips64"
-            else if final.isMsp430 then
-              "msp430"
-            else if final.isPower && final.is32bit then
-              "powerpc"
-            else if final.isPower && final.is64bit then
-              "powerpc64"
-            else if final.isRiscV && final.is64bit then
-              "riscv64"
-            else if final.isSparc then
-              "sparc"
+            else if final.isMips64n32 then
+              # N32 uses 32-bit pointers on a 64-bit CPU.
+              "mips${optionalString final.isLittleEndian "el"}"
+            else if final.isPower64 && final.isLittleEndian then
+              "powerpc64el"
             else if final.isx86_32 then
               "i386"
             else if final.isx86_64 then
               "amd64"
+            else if
+              lib.elem final.parsed.cpu.name [
+                "alpha"
+                "avr"
+                "loongarch64"
+                "m68k"
+                "mips"
+                "mipsel"
+                "mips64"
+                "mips64el"
+                "msp430"
+                "powerpc"
+                "powerpc64"
+                "riscv32"
+                "riscv64"
+                "s390x"
+                "sparc"
+                "sparc64"
+                "wasm32"
+                "wasm64"
+              ]
+            then
+              final.parsed.cpu.name
             else
               null;
           os =
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 2e3a82890f47..4c50830dfdc9 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -145,6 +145,32 @@ lib.runTests (
         expected = null;
       }
     );
+    test_nim_cpu = rec {
+      expr = lib.mapAttrs (config: _: (lib.systems.elaborate { inherit config; }).nim.cpu) expected;
+      expected = {
+        aarch64-linux-gnu = "arm64";
+        aarch64_be-none-elf = null;
+        loongarch64-linux-gnu = "loongarch64";
+        m68k-linux-gnu = "m68k";
+        mips-linux-gnu = "mips";
+        mipsel-linux-gnu = "mipsel";
+        mips64-linux-gnuabin32 = "mips";
+        mips64el-linux-gnuabin32 = "mipsel";
+        mips64-linux-gnuabi64 = "mips64";
+        mips64el-linux-gnuabi64 = "mips64el";
+        powerpc-linux-gnu = "powerpc";
+        powerpcle-none-eabi = null;
+        powerpc64-linux-gnuabielfv2 = "powerpc64";
+        powerpc64le-linux-gnu = "powerpc64el";
+        riscv32-linux-gnu = "riscv32";
+        riscv64-linux-gnu = "riscv64";
+        s390x-linux-gnu = "s390x";
+        sparc-linux-gnu = "sparc";
+        sparc64-linux-gnu = "sparc64";
+        wasm32-none-elf = "wasm32";
+        wasm64-none-elf = "wasm64";
+      };
+    };
     test_elaborate_config_over_system = {
       expr =
         (lib.systems.elaborate {
