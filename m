From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boinc: update to version 7.2.42
Date: Wed, 26 Mar 2014 14:01:26 +0000
Message-ID: <2041.patch.913b2a63afbe@nixpkgs.nixlore.dev>
In-Reply-To: <2041@nixpkgs.nixlore.dev>
References: <2041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2041/commits/913b2a63afbe5fda6024875e01a824db41a3f95b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/boinc/default.nix            | 21 +++++++------------
 .../science/misc/boinc/no-runscript.patch     | 13 ++++++++++++
 2 files changed, 20 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/science/misc/boinc/no-runscript.patch

diff --git a/pkgs/applications/science/misc/boinc/default.nix b/pkgs/applications/science/misc/boinc/default.nix
index 0bc5c3cb7c7c..dbba482ea9f3 100644
--- a/pkgs/applications/science/misc/boinc/default.nix
+++ b/pkgs/applications/science/misc/boinc/default.nix
@@ -3,12 +3,13 @@ mesa, libXmu, libXi, freeglut, libjpeg, libtool, wxGTK, xcbutil,
 sqlite, gtk, patchelf, libXScrnSaver, libnotify, libX11, libxcb }:
 
 stdenv.mkDerivation rec {
-  name = "boinc-7.0.44";
+  name = "boinc-${version}";
+  version = "7.2.42";
 
   src = fetchgit {
     url = "git://boinc.berkeley.edu/boinc-v2.git";
-    rev = "7c449b1fb8a681ceb27d6895751b62a2b3adf0f2";
-    sha256 = "0hdramyl9nip3gadp7xiaz8ngyld15i93d8ai1nsd04bmrvdfqia";
+    rev = "refs/tags/client_release/7.2/${version}";
+    sha256 = "1zifpi3mjgaj68fba6kammp3x7z8n2x164zz6fj91xfiapnan56j";
   };
 
   buildInputs = [ libtool automake autoconf m4 pkgconfig curl mesa libXmu libXi
@@ -16,16 +17,11 @@ stdenv.mkDerivation rec {
     libxcb xcbutil
   ];
 
-  postConfigure = ''
-    sed -i -e s,/etc,$out/etc, client/scripts/Makefile
-  '';
+  patches = [ ./no-runscript.patch ];
 
   NIX_LDFLAGS = "-lX11";
 
-  preConfigure = ''
-    ./_autosetup
-    configureFlags="$configureFlags --sysconfdir=$out/etc"
-  '';
+  preConfigure = "./_autosetup";
 
   enableParallelBuilding = true;
 
@@ -33,11 +29,8 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Free software for distributed and grid computing";
-
     homepage = http://boinc.berkeley.edu/;
-
-    license = "LGPLv2+";
-
+    license = stdenv.lib.licenses.lgpl21Plus;
     platforms = stdenv.lib.platforms.linux;  # arbitrary choice
   };
 }
diff --git a/pkgs/applications/science/misc/boinc/no-runscript.patch b/pkgs/applications/science/misc/boinc/no-runscript.patch
new file mode 100644
index 000000000000..0c0ff43167fe
--- /dev/null
+++ b/pkgs/applications/science/misc/boinc/no-runscript.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.am b/Makefile.am
+index 6322db1..9820912 100644
+--- a/Makefile.am
++++ b/Makefile.am
+@@ -21,7 +21,7 @@ if ENABLE_SERVER
+ endif
+ 
+ if ENABLE_CLIENT
+-   CLIENT_SUBDIRS = client client/scripts
++   CLIENT_SUBDIRS = client
+ endif
+ 
+ if ENABLE_MANAGER
