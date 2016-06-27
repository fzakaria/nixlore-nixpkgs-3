From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gnustep: override stdenv instead for non-clang systems
Date: Mon, 27 Jun 2016 17:26:06 +0000
Message-ID: <16556.patch.33915becaf00@nixpkgs.nixlore.dev>
In-Reply-To: <16556@nixpkgs.nixlore.dev>
References: <16556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16556/commits/33915becaf00f26b5b75fdbf0603b683976fc4b4
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/gnustep/base/default.nix   |  4 ++--
 .../tools/build-managers/gnustep/default.nix  | 20 +++++++++++++++++++
 .../gnustep/libobjc2/default.nix              |  4 ++--
 pkgs/top-level/all-packages.nix               |  5 +----
 4 files changed, 25 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gnustep/default.nix

diff --git a/pkgs/development/tools/build-managers/gnustep/base/default.nix b/pkgs/development/tools/build-managers/gnustep/base/default.nix
index 0b8f84c67ffc..79e51b480a51 100644
--- a/pkgs/development/tools/build-managers/gnustep/base/default.nix
+++ b/pkgs/development/tools/build-managers/gnustep/base/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, gnustep-make, gobjc }:
+{ stdenv, fetchFromGitHub, make, libobjc, libffi }:
 
 stdenv.mkDerivation rec {
   name = "gnustep-base-${version}";
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-importing-config" ];
 
-  buildInputs = [ gobjc gnustep-make ];
+  buildInputs = [ libobjc make libffi ];
 
   src = fetchFromGitHub {
     owner = "gnustep";
diff --git a/pkgs/development/tools/build-managers/gnustep/default.nix b/pkgs/development/tools/build-managers/gnustep/default.nix
new file mode 100644
index 000000000000..1371f34ab51b
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gnustep/default.nix
@@ -0,0 +1,20 @@
+{ clangStdenv, newScope }:
+
+let
+  callPackage = newScope self;
+
+  self = rec {
+    stdenv = clangStdenv;
+
+    make = callPackage ./make {};
+
+    xcode = callPackage ./xcode {};
+
+    base = callPackage ./base {
+      inherit libobjc make;
+    };
+
+    libobjc = callPackage ./libobjc2 {};
+  };
+
+in self
diff --git a/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix b/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix
index 5ac8a7df97ae..aab31f3e43c8 100644
--- a/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix
+++ b/pkgs/development/tools/build-managers/gnustep/libobjc2/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchFromGitHub, gobjc, cmake}:
+{stdenv, fetchFromGitHub, cmake, libffi}:
 
 stdenv.mkDerivation rec {
   name = "libobjc2-${version}";
@@ -9,5 +9,5 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "12v9pjg97h56mb114cqd22q1pdwhmxrgdw5hal74ddlrhiq1nzvi";
   };
-  buildInputs = [gobjc cmake];
+  buildInputs = [cmake libffi];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 585d253d74f7..b3a503615851 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10576,10 +10576,7 @@ in
     stubs = callPackages ../os-specific/darwin/stubs {};
   };
 
-  gnustep-make = callPackage ../development/tools/build-managers/gnustep/make {};
-  gnustep-xcode = callPackage ../development/tools/build-managers/gnustep/xcode {};
-  gnustep-base = callPackage ../development/tools/build-managers/gnustep/base {};
-  gnustep-libobjc2 = callPackage ../development/tools/build-managers/gnustep/libobjc2 {};
+  gnustep = recurseIntoAttrs (callPackage ../development/tools/build-managers/gnustep {});
 
   devicemapper = self.lvm2;
 
