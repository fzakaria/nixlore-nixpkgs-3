From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level: This might be good for debugging, but adds complexity
Date: Sun, 04 Dec 2016 01:20:01 +0000
Message-ID: <20889.patch.e591835e36b3@nixpkgs.nixlore.dev>
In-Reply-To: <20889@nixpkgs.nixlore.dev>
References: <20889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20889/commits/e591835e36b3d7ea93cc58c6bb89b86761f2f501
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix             | 12 ++++++++---
 pkgs/stdenv/debug.nix                      | 25 ++++++++++++++++++++++
 pkgs/stdenv/freebsd/default.nix            | 12 ++++++++---
 pkgs/stdenv/linux/default.nix              | 14 +++++++++---
 pkgs/stdenv/linux/make-bootstrap-tools.nix |  7 ------
 pkgs/stdenv/native/default.nix             | 12 ++++++++---
 6 files changed, 63 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/stdenv/debug.nix

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index b9044f25cd7a..2a825f228552 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -1,5 +1,11 @@
-{ lib, allPackages
-, system, platform, crossSystem, config
+{ _defaults    ? import ../debug.nix
+, argsResolved ? _defaults.extend (_: _: args)
+, lib          ? argsResolved.lib
+, allPackages  ? argsResolved.allPackages
+, system       ? argsResolved.system
+, platform     ? argsResolved.platform
+, crossSystem  ? argsResolved.crossSystem
+, config       ? argsResolved.config
 
 # Allow passing in bootstrap files directly so we can test the stdenv bootstrap process when changing the bootstrap tools
 , bootstrapFiles ? let
@@ -13,7 +19,7 @@
     cpio    = fetch { file = "cpio";  sha256 = "0lw057bmcqls96j0gv1n3mgl66q31mba7i413cbkkaf0rfzz3dxj"; };
     tarball = fetch { file = "bootstrap-tools.cpio.bz2"; sha256 = "13ihbj002pis3fgy1d9c4fi7flca21z9brjsjkklm82h5b4nlwxl"; executable = false; };
   }
-}:
+} @ args:
 
 assert crossSystem == null;
 
diff --git a/pkgs/stdenv/debug.nix b/pkgs/stdenv/debug.nix
new file mode 100644
index 000000000000..1c4f38f90021
--- /dev/null
+++ b/pkgs/stdenv/debug.nix
@@ -0,0 +1,25 @@
+# This file mimicks top-level/default.nix, and is used to provide default
+# arguments for testing stdenvs.
+
+let lib = import ../../lib; in
+
+builtins.trace
+
+"Information from pkgs/stdenv/debug.nix is strictly for debugging. You should not see this message durring normal use of nixpkgs."
+
+(lib.makeExtensible (self: {
+  test-pkgspath = ../..;
+
+  lib = import (self.test-pkgspath + "/lib");
+  platforms = import (self.test-pkgspath + "/pkgs/top-level/platforms.nix");
+  allPackages = args: import (self.test-pkgspath + "/pkgs/top-level/stage.nix") ({
+    inherit (self) lib;
+    nixpkgsFun = args: builtins.abort
+      "`nixpkgsFun` is too difficult to support for this mockup, and shouldn't be used by packages anyways.";
+  } // args);
+
+  system = builtins.currentSystem;
+  platform = self.platforms.selectPlatformBySystem self.system;
+  crossSystem = null;
+  config = {};
+}))
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index ea2ebcc7917a..992aa9b9aecf 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -1,6 +1,12 @@
-{ lib, allPackages
-, system, platform, crossSystem, config
-}:
+{ _defaults    ? import ../debug.nix
+, argsResolved ? _defaults.extend (_: _: args)
+, lib          ? argsResolved.lib
+, allPackages  ? argsResolved.allPackages
+, system       ? argsResolved.system
+, platform     ? argsResolved.platform
+, crossSystem  ? argsResolved.crossSystem
+, config       ? argsResolved.config
+} @ args:
 
 assert crossSystem == null;
 
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 34196359f525..291e0703515e 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -3,8 +3,16 @@
 # external (non-Nix) tools, such as /usr/bin/gcc, and it contains a C
 # compiler and linker that do not search in default locations,
 # ensuring purity of components produced by it.
-{ lib, allPackages
-, system, platform, crossSystem, config
+
+# The function defaults are for easy testing.
+{ _defaults    ? import ../debug.nix
+, argsResolved ? _defaults.extend (_: _: args)
+, lib          ? argsResolved.lib
+, allPackages  ? argsResolved.allPackages
+, system       ? argsResolved.system
+, platform     ? argsResolved.platform
+, crossSystem  ? argsResolved.crossSystem
+, config       ? argsResolved.config
 
 , bootstrapFiles ?
     if system == "i686-linux" then import ./bootstrap/i686.nix
@@ -14,7 +22,7 @@
     else if system == "armv7l-linux" then import ./bootstrap/armv7l.nix
     else if system == "mips64el-linux" then import ./bootstrap/loongson2f.nix
     else abort "unsupported platform for the pure Linux stdenv"
-}:
+} @ args:
 
 assert crossSystem == null;
 
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 7063d7bfcb6a..1ecb222af3ec 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -175,13 +175,6 @@ rec {
 
   bootstrapTools = (import ./default.nix {
     inherit system bootstrapFiles;
-
-    lib = assert false; null;
-    allPackages = assert false; null;
-
-    platform = assert false; null;
-    crossSystem = assert false; null;
-    config = assert false; null;
   }).bootstrapTools;
 
   test = derivation {
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
index 8396bd0cb017..ec92bf074fed 100644
--- a/pkgs/stdenv/native/default.nix
+++ b/pkgs/stdenv/native/default.nix
@@ -1,6 +1,12 @@
-{ lib, allPackages
-, system, platform, crossSystem, config
-}:
+{ _defaults    ? import ../debug.nix
+, argsResolved ? _defaults.extend (_: _: args)
+, lib          ? argsResolved.lib
+, allPackages  ? argsResolved.allPackages
+, system       ? argsResolved.system
+, platform     ? argsResolved.platform
+, crossSystem  ? argsResolved.crossSystem
+, config       ? argsResolved.config
+} @ args:
 
 assert crossSystem == null;
 
