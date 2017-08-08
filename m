From: "kiloreux" <kiloreux@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Implement other required changes
Date: Tue, 08 Aug 2017 07:09:23 +0000
Message-ID: <28034.patch.c74d0d460f30@nixpkgs.nixlore.dev>
In-Reply-To: <28034@nixpkgs.nixlore.dev>
References: <28034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28034/commits/c74d0d460f3070de23fd55fc81822d23bc0bd686
X-GitHub-Login: kiloreux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libopencore/default.nix         | 20 -------------------
 .../libraries/opencore-amr/default.nix        | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++--
 3 files changed, 22 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/libraries/libopencore/default.nix
 create mode 100644 pkgs/development/libraries/opencore-amr/default.nix

diff --git a/pkgs/development/libraries/libopencore/default.nix b/pkgs/development/libraries/libopencore/default.nix
deleted file mode 100644
index 9a8787ad7f49..000000000000
--- a/pkgs/development/libraries/libopencore/default.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-{ stdenv, fetchurl }:
-
-let
-    version = "0.1.5";
-in 
-stdenv.mkDerivation {
-  name = "opencore-amr-${version}";
-  src = fetchurl {
-    url = "https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-${version}.tar.gz";
-    sha256 = "0hfk9khz3by0119h3jdwgdfd7jgkdbzxnmh1wssvylgnsnwnq01c";
-  };
-  
-  meta = {
-    homepage = https://opencore-amr.sourceforge.io/;
-    description = "Library of OpenCORE Framework implementation of Adaptive Multi Rate Narrowband and Wideband (AMR-NB and AMR-WB) speech codec. 
-    Library of VisualOn implementation of Adaptive Multi Rate Wideband (AMR-WB)";
-    license = stdenv.lib.licenses.asl20;
-    maintainers = [ stdenv.lib.maintainers.kiloreux ];
-  };
-}
diff --git a/pkgs/development/libraries/opencore-amr/default.nix b/pkgs/development/libraries/opencore-amr/default.nix
new file mode 100644
index 000000000000..9a8787ad7f49
--- /dev/null
+++ b/pkgs/development/libraries/opencore-amr/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl }:
+
+let
+    version = "0.1.5";
+in 
+stdenv.mkDerivation {
+  name = "opencore-amr-${version}";
+  src = fetchurl {
+    url = "https://vorboss.dl.sourceforge.net/project/opencore-amr/opencore-amr/opencore-amr-${version}.tar.gz";
+    sha256 = "0hfk9khz3by0119h3jdwgdfd7jgkdbzxnmh1wssvylgnsnwnq01c";
+  };
+  
+  meta = {
+    homepage = https://opencore-amr.sourceforge.io/;
+    description = "Library of OpenCORE Framework implementation of Adaptive Multi Rate Narrowband and Wideband (AMR-NB and AMR-WB) speech codec. 
+    Library of VisualOn implementation of Adaptive Multi Rate Wideband (AMR-WB)";
+    license = stdenv.lib.licenses.asl20;
+    maintainers = [ stdenv.lib.maintainers.kiloreux ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 378f334c45f7..e4adb1e282b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4682,8 +4682,6 @@ with pkgs;
     openssl = null;
   };
 
-  opencore-amr = callPackage ../development/libraries/libopencore { };
-  
   ding-libs = callPackage ../tools/misc/ding-libs { };
 
   sssd = callPackage ../os-specific/linux/sssd {
@@ -9640,6 +9638,8 @@ with pkgs;
 
   opencollada = callPackage ../development/libraries/opencollada { };
 
+  opencore-amr = callPackage ../development/libraries/opencore-amr { };
+  
   opencsg = callPackage ../development/libraries/opencsg { };
 
   openct = callPackage ../development/libraries/openct { };
