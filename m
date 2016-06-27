From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gnustep: fix building on Linux [wip]
Date: Mon, 27 Jun 2016 17:26:04 +0000
Message-ID: <16556.patch.ad02a85a50a3@nixpkgs.nixlore.dev>
In-Reply-To: <16556@nixpkgs.nixlore.dev>
References: <16556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16556/commits/ad02a85a50a36a5890a34b4019f83d44eeb94381
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-managers/gnustep/base/default.nix   | 19 +++++++++++++++++++
 .../build-managers/gnustep/make/default.nix   |  6 ++++--
 .../build-managers/gnustep/xcode/default.nix  | 16 ++++++----------
 pkgs/top-level/all-packages.nix               | 15 +++++++++++----
 4 files changed, 40 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/development/tools/build-managers/gnustep/base/default.nix

diff --git a/pkgs/development/tools/build-managers/gnustep/base/default.nix b/pkgs/development/tools/build-managers/gnustep/base/default.nix
new file mode 100644
index 000000000000..0b8f84c67ffc
--- /dev/null
+++ b/pkgs/development/tools/build-managers/gnustep/base/default.nix
@@ -0,0 +1,19 @@
+{ stdenv, fetchFromGitHub, gnustep-make, gobjc }:
+
+stdenv.mkDerivation rec {
+  name = "gnustep-base-${version}";
+  version = "0.1";
+
+  installFlags = "DESTDIR=$(out)";
+
+  configureFlags = [ "--disable-importing-config" ];
+
+  buildInputs = [ gobjc gnustep-make ];
+
+  src = fetchFromGitHub {
+    owner = "gnustep";
+    repo = "base";
+    rev = "6ae70e5242e005f66175a87160b7e8e79bb46142";
+    sha256 = "15z3kl0m8g63nigpl6j1ckffdwaqvmgfcgpix923wy9hm35rb9hs";
+  };
+}
diff --git a/pkgs/development/tools/build-managers/gnustep/make/default.nix b/pkgs/development/tools/build-managers/gnustep/make/default.nix
index a58273e6086e..8d3d0c629e32 100644
--- a/pkgs/development/tools/build-managers/gnustep/make/default.nix
+++ b/pkgs/development/tools/build-managers/gnustep/make/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
   patchPhase = ''
     substituteInPlace GNUmakefile.in \
       --replace which type \
+      --replace 'override GNUSTEP_CONFIG_FILE = ' 'GNUSTEP_CONFIG_FILE = ' \
       --replace 'tooldir = $(DESTDIR)' 'tooldir = ' \
       --replace 'makedir = $(DESTDIR)' 'makedir = ' \
       --replace 'mandir  = $(DESTDIR)' 'mandir  = '
@@ -23,12 +24,13 @@ stdenv.mkDerivation rec {
       --replace /Library/GNUstep "$out"
   '';
 
-  installFlags = "DESTDIR=$(out)";
+  installFlags = "DESTDIR=$(out) GNUSTEP_CONFIG_FILE=$(out)/etc/GNUstep/GNUstep.conf";
 
   postInstall = ''
     mkdir -p $out/nix-support
     cat >$out/nix-support/setup-hook <<EOF
-      . $out/Library/GNUstep/Makefiles/GNUstep.sh
+      export GNUSTEP_CONFIG_FILE=$out/etc/GNUstep/GNUstep.conf
+      . $out/share/GNUstep/Makefiles/GNUstep.sh
     EOF
   '';
 }
diff --git a/pkgs/development/tools/build-managers/gnustep/xcode/default.nix b/pkgs/development/tools/build-managers/gnustep/xcode/default.nix
index 4f31c6df6d88..b0c33c2ef8e5 100644
--- a/pkgs/development/tools/build-managers/gnustep/xcode/default.nix
+++ b/pkgs/development/tools/build-managers/gnustep/xcode/default.nix
@@ -1,22 +1,18 @@
-{ stdenv, fetchgit, gnustep-make, Foundation, libobjc }:
+{ stdenv, fetchFromGitHub, gnustep-make, gobjc, gnustep-base }:
 
 stdenv.mkDerivation rec {
   name = "xcode-${version}";
-  version = "1.0";
+  version = "0.1";
 
   makeFlags = "messages=yes";
 
   installFlags = "DESTDIR=$(out)";
 
-  __impureHostDeps = [
-    "/System/Library/PrivateFrameworks/UIFoundation.framework/Versions/A/UIFoundation"
-    "/usr/lib/libextension.dylib"
-  ];
+  buildInputs = [ gnustep-make gnustep-base gobjc ];
 
-  buildInputs = [ gnustep-make Foundation libobjc ];
-
-  src = fetchgit {
-    url = "https://github.com/gnustep/xcode";
+  src = fetchFromGitHub {
+    owner = "gnustep";
+    repo = "xcode";
     rev = "cc5016794e44f9998674120a5e4625aa09ca455a";
     sha256 = "85420f3f61091b2e4548cf5e99d886cb9c72cf07b8b9fae3eebc87e7b6b7e54a";
   };
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98da5f419933..26e0789b560b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4466,6 +4466,15 @@ in
     profiledCompiler = false;
   });
 
+  gobjc = wrapCC (gcc.cc.override {
+    name = "gobjc";
+    langObjC = true;
+    langObjCpp = true;
+    langCC = false;
+    langC = false;
+    profiledCompiler = false;
+  });
+
   gcj = gcj49;
   gcj49 = wrapCC (gcc49.cc.override {
     name = "gcj";
@@ -10570,10 +10579,8 @@ in
   };
 
   gnustep-make = callPackage ../development/tools/build-managers/gnustep/make {};
-  gnustep-xcode = callPackage ../development/tools/build-managers/gnustep/xcode {
-    inherit (darwin.apple_sdk.frameworks) Foundation;
-    inherit (darwin) libobjc;
-  };
+  gnustep-xcode = callPackage ../development/tools/build-managers/gnustep/xcode {};
+  gnustep-base = callPackage ../development/tools/build-managers/gnustep/base {};
 
   devicemapper = self.lvm2;
 
