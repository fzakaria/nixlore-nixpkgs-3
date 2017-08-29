From: "AndersonTorres" <torres.anderson.85@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Desmume: fix gcc6 problem
Date: Tue, 29 Aug 2017 02:12:39 +0000
Message-ID: <28667.patch.463e58574c4d@nixpkgs.nixlore.dev>
In-Reply-To: <28667@nixpkgs.nixlore.dev>
References: <28667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28667/commits/463e58574c4d1792ef994ea4a1283c93f1ce9007
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And also, add a git version (not working fully)
---
 pkgs/misc/emulators/desmume/default.nix | 29 ++++++-----
 pkgs/misc/emulators/desmume/git.nix     | 64 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  9 +++-
 3 files changed, 88 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/misc/emulators/desmume/git.nix

diff --git a/pkgs/misc/emulators/desmume/default.nix b/pkgs/misc/emulators/desmume/default.nix
index 3e7b033b5788..4915c0dbe2ef 100644
--- a/pkgs/misc/emulators/desmume/default.nix
+++ b/pkgs/misc/emulators/desmume/default.nix
@@ -1,11 +1,10 @@
 { stdenv, fetchurl, fetchpatch
 , pkgconfig, libtool, intltool
-, libXmu
-, lua
-, agg, alsaLib, soundtouch, openal
-, desktop_file_utils
+, lua , libXmu, agg, alsaLib, soundtouch
 , gtk2, gtkglext, libglade, pangox_compat
-, mesa_glu, libpcap, SDL, zziplib }:
+, openal , mesa_noglu, mesa_glu
+, SDL, zziplib, libpcap
+, desktop_file_utils }:
 
 with stdenv.lib;
 stdenv.mkDerivation rec {
@@ -27,16 +26,21 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs =
-  [ pkgconfig libtool intltool libXmu lua agg alsaLib soundtouch
-    openal desktop_file_utils gtk2 gtkglext libglade pangox_compat
-    mesa_glu libpcap SDL zziplib ];
+  [ pkgconfig libtool intltool lua libXmu agg alsaLib
+    soundtouch gtk2 gtkglext libglade pangox_compat openal
+    mesa_glu mesa_noglu.osmesa SDL zziplib libpcap
+    desktop_file_utils ];    
 
+  hardeningDisable = [ "format" ];
+  
   configureFlags = [
-    "--disable-glade"  # Failing on compile step
-    "--enable-openal"
+    "--enable-osmesa"
     "--enable-glx"
+    "--enable-openal"
+    "--enable-glade"
     "--enable-hud"
-    "--enable-wifi" ];
+    "--disable-wifi"
+  ];
 
   meta = {
     description = "An open-source Nintendo DS emulator";
@@ -47,10 +51,9 @@ stdenv.mkDerivation rec {
       roms. DeSmuME is also able to emulate nearly all of the
       commercial nds rom titles which other DS Emulators aren't.
     '';
-    homepage = http://www.desmume.com ;
+    homepage = http://www.desmume.com;
     license = licenses.gpl1Plus;
     maintainers = [ maintainers.AndersonTorres ];
     platforms = platforms.linux;
   };
 }
-# TODO: investigate glade
diff --git a/pkgs/misc/emulators/desmume/git.nix b/pkgs/misc/emulators/desmume/git.nix
new file mode 100644
index 000000000000..5c11426a362b
--- /dev/null
+++ b/pkgs/misc/emulators/desmume/git.nix
@@ -0,0 +1,64 @@
+{ stdenv, fetchgit
+, autoreconfHook , pkgconfig, libtool, intltool
+, lua , libXmu, agg, alsaLib, soundtouch
+, gtk2, gtkglext, libglade, pangox_compat
+, openal , mesa_noglu, mesa_glu
+, SDL, zziplib, libpcap
+, desktop_file_utils }:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+
+  name = "desmume-${version}";
+  version = "0.9.11-git-2017-09-16";
+
+  src = fetchgit {
+    url = "https://github.com/TASVideos/desmume";
+    rev = "8f2c85fe86ec48da89f16f2830dea5560b7a029c";
+    sha256 = "1fh6h96wd7181nbckr07lq59n89r7i3g2nk48v6yym5qcjmgv53c";
+    fetchSubmodules = true;
+  };
+
+  buildInputs =
+  [ autoreconfHook pkgconfig
+    libtool intltool lua libXmu agg alsaLib soundtouch
+    gtk2 gtkglext libglade pangox_compat openal
+    mesa_glu mesa_noglu.osmesa SDL zziplib libpcap
+    desktop_file_utils ];    
+
+  hardeningDisable = [ "format" ];
+  
+  configureFlags = [
+    "--enable-osmesa"
+    "--enable-glx"
+    "--enable-openal"
+    "--enable-glade"
+    "--disable-hud"
+    "--disable-wifi"
+  ];
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/desmume/src/frontend/posix/
+  '';
+  
+  meta = {
+    description = "An open-source Nintendo DS emulator";
+    longDescription = ''
+      DeSmuME is a freeware emulator for the NDS roms & Nintendo DS
+      Lite games created by YopYop156. It supports many homebrew nds
+      rom demoes as well as a handful of Wireless Multiboot demo nds
+      roms. DeSmuME is also able to emulate nearly all of the
+      commercial nds rom titles which other DS Emulators aren't.
+    '';
+    homepage = http://www.desmume.com;
+    license = licenses.gpl1Plus;
+    maintainers = [ maintainers.AndersonTorres ];
+    platforms = platforms.linux;
+    broken = true;
+  };
+}
+# TODO:
+# - According to Arch, HUD causes SIGSEGV in GTK version;
+# - CLI version also SIGSEGVs
+# - Only desmume-glade really works
+# - '--disable-hud' doesn't work; it is completely ignored
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fdfa50b75ad..e9acb192a254 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18692,7 +18692,14 @@ with pkgs;
 
   darling-dmg = callPackage ../tools/filesystems/darling-dmg { };
 
-  desmume = callPackage ../misc/emulators/desmume { inherit (pkgs.gnome2) gtkglext libglade; };
+  desmume = callPackage ../misc/emulators/desmume {
+    inherit (pkgs.gnome2) gtkglext libglade;
+  };
+
+  desmume-git = callPackage ../misc/emulators/desmume/git.nix {
+    inherit (pkgs.gnome2) gtkglext libglade;
+  };
+  
 
   dbacl = callPackage ../tools/misc/dbacl { };
 
