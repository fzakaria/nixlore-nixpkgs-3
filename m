From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rccl: fix buildTests
Date: Thu, 17 Dec 2026 12:46:25 +0000
Message-ID: <603755.patch.d3f66438f9ff@nixpkgs.nixlore.dev>
In-Reply-To: <603755@nixpkgs.nixlore.dev>
References: <603755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603755/commits/d3f66438f9ffba385a38acf204254e7112c3bd08
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/rocm-modules/7/rccl/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/rocm-modules/7/rccl/default.nix b/pkgs/development/rocm-modules/7/rccl/default.nix
index f1facceb0a6b..391837f715d0 100644
--- a/pkgs/development/rocm-modules/7/rccl/default.nix
+++ b/pkgs/development/rocm-modules/7/rccl/default.nix
@@ -172,12 +172,20 @@ stdenv.mkDerivation (finalAttrs: {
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
+    # By soname: clr doesn't ship the ASan runtime, autoPatchelfHook finds it in compiler-rt
     lib.optionalString useAsan ''
       patchelf \
-        --add-needed ${clr}/llvm/lib/linux/libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so \
+        --add-needed libclang_rt.asan-${stdenv.hostPlatform.parsed.cpu.name}.so \
         $out/lib/librccl.so
     ''
     + lib.optionalString buildTests ''
