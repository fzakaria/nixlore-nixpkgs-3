From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/67] rocmPackages_10.hipfort: 7.2.4 -> 10.0.0
Date: Mon, 07 Dec 2026 13:05:19 +0000
Message-ID: <598757.patch.d31ea9cd2fdd@nixpkgs.nixlore.dev>
In-Reply-To: <598757@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757/commits/d31ea9cd2fdd3cde8edf9cabe985017ecd8c09a5
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207130519.SpTzwIrV7dW-bSKz2AmAmDRIMRIyqaz3HgY4JNRJHCQ@z>

---
 pkgs/development/rocm-modules/10/default.nix   |  2 +-
 .../rocm-modules/10/hipfort/default.nix        | 18 ++----------------
 2 files changed, 3 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/rocm-modules/10/default.nix b/pkgs/development/rocm-modules/10/default.nix
index ae6045209e95..e1ff126a719c 100644
--- a/pkgs/development/rocm-modules/10/default.nix
+++ b/pkgs/development/rocm-modules/10/default.nix
@@ -129,7 +129,7 @@ let
 
       #hipsparse = self.callPackage ./hipsparse { };
 
-      #hipfort = self.callPackage ./hipfort { };
+      hipfort = self.callPackage ./hipfort { };
 
       #hipfft = self.callPackage ./hipfft { };
 
diff --git a/pkgs/development/rocm-modules/10/hipfort/default.nix b/pkgs/development/rocm-modules/10/hipfort/default.nix
index 72519db7b045..0ae5d72c734a 100644
--- a/pkgs/development/rocm-modules/10/hipfort/default.nix
+++ b/pkgs/development/rocm-modules/10/hipfort/default.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hipfort";
-  version = "7.2.4";
+  version = "10.0.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "hipfort";
     tag = "rocm-${finalAttrs.version}";
-    hash = "sha256-XaB4jauCN41tgD1YHHA2td/yckwfMBemBe/iL0SCxQo=";
+    hash = "sha256-qyBz+zFwJOjjmKFKKw9Cxo7kDDXlMFhPhuJIYykPpDs=";
   };
 
   __structuredAttrs = true;
@@ -42,20 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
   ];
 
-  postPatch = ''
-    patchShebangs bin
-
-    substituteInPlace bin/hipfc bin/mymcpu \
-      --replace-fail "/bin/cat" "cat"
-
-    substituteInPlace bin/CMakeLists.txt \
-      --replace-fail "/bin/mkdir" "mkdir" \
-      --replace-fail "/bin/cp" "cp" \
-      --replace-fail "/bin/sed" "sed" \
-      --replace-fail "/bin/chmod" "chmod" \
-      --replace-fail "/bin/ln" "ln"
-  '';
-
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
 
   meta = {
