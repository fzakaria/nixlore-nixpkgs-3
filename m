From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpfilter: 0.7.0 -> 0.8.0
Date: Mon, 14 Dec 2026 10:48:21 +0000
Message-ID: <602273.patch.95444786c55c@nixpkgs.nixlore.dev>
In-Reply-To: <602273@nixpkgs.nixlore.dev>
References: <602273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602273/commits/95444786c55c323be99e526a14d5f401a4863706
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpfilter/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bp/bpfilter/package.nix b/pkgs/by-name/bp/bpfilter/package.nix
index 2d9d18f7be47..a90672b9d0e6 100644
--- a/pkgs/by-name/bp/bpfilter/package.nix
+++ b/pkgs/by-name/bp/bpfilter/package.nix
@@ -1,6 +1,7 @@
 {
   bison,
   clangStdenv,
+  clang-tools,
   cmake,
   cmocka,
   doxygen,
@@ -20,17 +21,18 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "bpfilter";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "meta";
     repo = "bpfilter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7WEPyfaB7WRlSrlgqbt/T/2H62mN+o/5Fm80Z0C0ztk=";
+    hash = "sha256-Kd9HTqlusQOgWMW4k3ADqbmFgrmrwZgXt/KJHh2CsAY=";
   };
 
   nativeBuildInputs = [
     bison
+    clang-tools
     cmake
     cmocka
     doxygen
@@ -50,9 +52,7 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags = [
     "-DDEFAULT_PROJECT_VERSION=${finalAttrs.version}"
-    "-DNO_TESTS=1" # tries to clone nftables
-    "-DNO_CHECKS=1"
-    "-DNO_BENCHMARKS=1"
+    "-DWITH_TESTS=OFF"
   ];
 
   outputs = [
