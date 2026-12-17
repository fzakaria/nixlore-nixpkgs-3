From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rccl: fix buildTests
Date: Thu, 17 Dec 2026 12:46:25 +0000
Message-ID: <603755.patch.d397828ad062@nixpkgs.nixlore.dev>
In-Reply-To: <603755@nixpkgs.nixlore.dev>
References: <603755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603755/commits/d397828ad062975c1102a1bb7321db686962b7f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/10/rccl/default.nix |  6 ++----
 pkgs/development/rocm-modules/7/rccl/default.nix  | 15 +++++++++------
 2 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/rccl/default.nix b/pkgs/development/rocm-modules/10/rccl/default.nix
index 9ac54dc953d3..772c56114c3f 100644
--- a/pkgs/development/rocm-modules/10/rccl/default.nix
+++ b/pkgs/development/rocm-modules/10/rccl/default.nix
@@ -130,10 +130,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   postInstall =
-    lib.optionalString useAsan ''
-      patchelf --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so $out/lib/librccl.so
-    ''
-    + lib.optionalString buildTests ''
+    # -shared-libsan already links the ASan runtime, autoPatchelfHook adds compiler-rt to the RPATH
+    lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/* $test/bin
       rmdir $out/bin
diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index f1facceb0a6b..90626b6c3ee7 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -172,15 +172,18 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "cmake_minimum_required(VERSION 2.8.2)" \
         "cmake_minimum_required(VERSION 3.10)"
+  ''
+  # HOST_OS_ID is read from /etc/os-release, which doesn't exist in the sandbox
+  + lib.optionalString buildTests ''
+    substituteInPlace test/CMakeLists.txt \
+      --replace-fail \
+        '${"\${HOST_OS_ID}"}' \
+        '"ubuntu"'
   '';
 
   postInstall =
-    lib.optionalString useAsan ''
-      patchelf \
-        --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so \
-        $out/lib/librccl.so
-    ''
-    + lib.optionalString buildTests ''
+    # -shared-libsan already links the ASan runtime, autoPatchelfHook adds compiler-rt to the RPATH
+    lib.optionalString buildTests ''
       mkdir -p $test/bin
       mv $out/bin/* $test/bin
       rmdir $out/bin
