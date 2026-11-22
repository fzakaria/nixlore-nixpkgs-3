From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] lean4-unwrapped: clean up nativeBuildInputs
Date: Sun, 22 Nov 2026 17:56:11 +0000
Message-ID: <591796.patch.e9906dd54655@nixpkgs.nixlore.dev>
In-Reply-To: <591796@nixpkgs.nixlore.dev>
References: <591796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591796/commits/e9906dd5465500bf9f265361eecfd6a48b77b1ed
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean4-unwrapped/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/lean4-unwrapped/package.nix b/pkgs/by-name/le/lean4-unwrapped/package.nix
index 589240871f16..49b1ee47c4cc 100644
--- a/pkgs/by-name/le/lean4-unwrapped/package.nix
+++ b/pkgs/by-name/le/lean4-unwrapped/package.nix
@@ -82,10 +82,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    cadical'
     cmake
     pkg-config
-    leangz # Provides leantar
     gitMinimal
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -116,9 +114,12 @@ stdenv.mkDerivation (finalAttrs: {
   # Intentionally untyped i.e. no `-DFOO:BOOL=FALSE`. The top-level CMakeLists.txt will not forward
   # the flags to each stage otherwise.
   cmakeFlags = [
+    "-DCADICAL=${lib.getExe cadical'}"
     "-DCADICAL_INCLUDE_DIR=${lib.getDev cadical'}/include"
     "-DCADICAL_LIB=${lib.getLib cadical'}/lib/libcadical.a"
 
+    "-DLEANTAR=${lib.getExe leangz}"
+
     "-DFETCHCONTENT_FULLY_DISCONNECTED=ON"
     "-DUSE_MIMALLOC=${if enableMimalloc then "ON" else "OFF"}"
 
