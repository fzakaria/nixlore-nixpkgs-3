From: "Aaron Schif" <aaronschif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] Add the antigen package manager.
Date: Fri, 11 Sep 2015 00:36:10 +0000
Message-ID: <9784.patch.2bb28a231160@nixpkgs.nixlore.dev>
In-Reply-To: <9784@nixpkgs.nixlore.dev>
References: <9784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9784/commits/2bb28a231160dcf92b7bc3cd46e997cd1ebad766
X-GitHub-Login: danwwagner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                           |  1 +
 .../package-management/antigen/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  8 ++++--
 3 files changed, 34 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/package-management/antigen/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index b43b8385f550..826de36248c4 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -7,6 +7,7 @@
      so it's easy to ping a package @maintainer.
   */
 
+  aaronschif = "Aaron Schif <aaronschif@gmail.com>";
   abaldeau = "Andreas Baldeau <andreas@baldeau.net>";
   abbradar = "Nikolay Amiantov <ab@fmap.me>";
   adev	   = "Adrien Devresse <adev@adev.name>";
diff --git a/pkgs/tools/package-management/antigen/default.nix b/pkgs/tools/package-management/antigen/default.nix
new file mode 100644
index 000000000000..877571bf2325
--- /dev/null
+++ b/pkgs/tools/package-management/antigen/default.nix
@@ -0,0 +1,28 @@
+{stdenv, fetchurl}:
+stdenv.mkDerivation rec {
+  name = "antigen-${version}";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = https://github.com/zsh-users/antigen/archive/v1.tar.gz;
+    sha256 = "0ivq9lzqqbkcyscbh3hhp44iwvmhfcqbkzn87ai3cgmwsysxfjvd";
+  };
+
+  phases = "unpackPhase installPhase";
+
+  installPhase = ''
+    mkdir -p $prefix/bin/
+    cp antigen.zsh $prefix/bin/
+  '';
+
+  meta = {
+    description = "Package manager for the zsh shell.";
+    maintainers = [ stdenv.lib.maintainers.aaronschif ];
+    longDescription = ''
+      Antigen is a small set of functions that help you easily manage your shell (zsh) plugins,
+      called bundles. The concept is pretty much the same as bundles in a typical vim+pathogen
+      setup. Antigen is to zsh, what Vundle is to vim.
+    '';
+    homepage = https://github.com/zsh-users/antigen;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da574c93fed4..ff6b8442536b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -573,6 +573,8 @@ let
 
   analog = callPackage ../tools/admin/analog {};
 
+  antigen = callPackage ../tools/package-management/antigen {};
+
   apktool = callPackage ../development/tools/apktool {
     buildTools = androidenv.buildTools;
   };
@@ -721,7 +723,7 @@ let
 
   bc = callPackage ../tools/misc/bc { };
 
-  bdf2psf = callPackage ../tools/misc/bdf2psf { };  
+  bdf2psf = callPackage ../tools/misc/bdf2psf { };
 
   bcache-tools = callPackage ../tools/filesystems/bcache-tools { };
 
@@ -6289,8 +6291,8 @@ let
   freealut = callPackage ../development/libraries/freealut { };
 
   freeglut = callPackage ../development/libraries/freeglut { };
-  
-  freenect = callPackage ../development/libraries/freenect { 
+
+  freenect = callPackage ../development/libraries/freenect {
       inherit (xlibs) libXi libXmu;
   };
 
