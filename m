From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ksmxx: 2017-10-03 -> 2017-10-10
Date: Fri, 06 Oct 2017 20:32:20 +0000
Message-ID: <30167.patch.9087f56b3266@nixpkgs.nixlore.dev>
In-Reply-To: <30167@nixpkgs.nixlore.dev>
References: <30167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30167/commits/9087f56b32662a98e55adb796c4ade0d02f92736
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kmsxx/default.nix | 15 ++++++++-------
 pkgs/top-level/python-packages.nix           |  2 +-
 2 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/kmsxx/default.nix b/pkgs/development/libraries/kmsxx/default.nix
index 06a288ec4deb..490732c38025 100644
--- a/pkgs/development/libraries/kmsxx/default.nix
+++ b/pkgs/development/libraries/kmsxx/default.nix
@@ -1,13 +1,14 @@
-{ stdenv, fetchgit, cmake, pkgconfig, libdrm, python }:
+{ stdenv, fetchFromGitHub, cmake, pkgconfig, libdrm, python }:
 
 stdenv.mkDerivation rec {
-  name = "kmsxx-2017-10-03";
+  name = "kmsxx-2017-10-10";
 
-  src = fetchgit {
-    url = "https://github.com/tomba/kmsxx";
+  src = fetchFromGitHub {
+    owner = "tomba";
+    repo = "kmsxx";
     fetchSubmodules = true;
-    rev = "35d54fdddd6d7add49efbb0d9dec30816de96c90";
-    sha256 = "144gjqz6bxsn4j7k8q8309ph9czmr8rd4vzwfayw3airplnz5zka";
+    rev = "f32b82c17cd357ae1c8ed2636266113955293feb";
+    sha256 = "14panqdqq83wh6wym5afdiyrr78mb12ga63pgrppj27kgv398yjj";
   };
 
   enableParallelBuilding = true;
@@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "C++11 library, utilities and python bindings for Linux kernel mode setting";
     homepage = https://github.com/tomba/kmsxx;
     license = licenses.mpl20;
-    maintainers = [ maintainers.gnidorah ];
+    maintainers = with maintainers; [ gnidorah ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b990ca52b976..a8a06bef1e08 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15604,7 +15604,7 @@ in {
   pika-pool = callPackage ../development/python-modules/pika-pool { };
   platformio = callPackage ../development/python-modules/platformio { };
 
-  pykms = callPackage ../development/libraries/kmsxx { };
+  kmsxx = callPackage ../development/libraries/kmsxx { };
 
   pylibconfig2 = buildPythonPackage rec {
     name = "pylibconfig2-${version}";
