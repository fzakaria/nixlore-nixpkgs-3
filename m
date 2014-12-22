From: "Charles Strahan" <charles.c.strahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] libuchardet: new package
Date: Mon, 22 Dec 2014 04:59:36 +0000
Message-ID: <5430.patch.9dca7e1b6c74@nixpkgs.nixlore.dev>
In-Reply-To: <5430@nixpkgs.nixlore.dev>
References: <5430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5430/commits/9dca7e1b6c74e71ab6188c52234f7cd76e847a07
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yet another C wrapper for Mozilla's Universal Charset Detector C++ API.
---
 .../libraries/libuchardet/default.nix         | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/libuchardet/default.nix

diff --git a/pkgs/development/libraries/libuchardet/default.nix b/pkgs/development/libraries/libuchardet/default.nix
new file mode 100644
index 000000000000..86428e08c475
--- /dev/null
+++ b/pkgs/development/libraries/libuchardet/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchFromGitHub, cmake }:
+
+stdenv.mkDerivation rec {
+  name = "libuchardet-${version}";
+
+  version = "0.0.1";
+
+  src = fetchFromGitHub {
+    owner  = "BYVoid";
+    repo   = "uchardet";
+    rev    = "69b7133995e4ee260b093323c57a7f8c6c6803b8";
+    sha256 = "0yqrc9a7wxsh2fvigjppjp55v4r1q8p40yh048xsvl3kly2rkqy9";
+  };
+
+  buildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = "Mozilla's Universal Charset Detector C/C++ API";
+    homepage    = https://www.byvoid.com/zht/project/uchardet;
+    license     = licenses.mpl11;
+    maintainers = with maintainers; [ cstrahan ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16f845e52e26..3d24427c3f39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5713,6 +5713,8 @@ let
 
   libchardet = callPackage ../development/libraries/libchardet { };
 
+  libuchardet = callPackage ../development/libraries/libuchardet { };
+
   libchop = callPackage ../development/libraries/libchop { };
 
   libcm = callPackage ../development/libraries/libcm { };
