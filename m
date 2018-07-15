From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] st: add flags to integrate some official patches
Date: Sun, 15 Jul 2018 18:58:54 +0000
Message-ID: <43579.patch.b5de6534f681@nixpkgs.nixlore.dev>
In-Reply-To: <43579@nixpkgs.nixlore.dev>
References: <43579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43579/commits/b5de6534f681d9a56abb52877ba640ebb23dc8c3
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/st/default.nix | 33 +++++++++++++++++++++++----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/st/default.nix b/pkgs/applications/misc/st/default.nix
index 3562a4f9b168..0e897c4fcde2 100644
--- a/pkgs/applications/misc/st/default.nix
+++ b/pkgs/applications/misc/st/default.nix
@@ -1,18 +1,41 @@
-{ stdenv, fetchurl, pkgconfig, writeText, makeWrapper, libX11, ncurses, libXext
-, libXft, fontconfig, dmenu, conf ? null, patches ? [], extraLibs ? []}:
+{ stdenv, fetchpatch, fetchurl, pkgconfig, writeText, makeWrapper, libX11, ncurses, libXext
+, libXft, fontconfig, dmenu, conf ? null, patches ? [], extraLibs ? []
+, withAlpha ? false, withClipboard ? false, withHidecursor ? false,  }:
 
 with stdenv.lib;
 
 let patches' = if patches == null then [] else patches;
 in stdenv.mkDerivation rec {
-  name = "st-0.8.1";
+  name = "st-${version}";
+  version = "0.8.1";
 
   src = fetchurl {
     url = "https://dl.suckless.org/st/${name}.tar.gz";
     sha256 = "09k94v3n20gg32xy7y68p96x9dq5msl80gknf9gbvlyjp3i0zyy4";
   };
 
-  patches = patches';
+  alphaPatch = fetchpatch {
+    name = "st-alpha.patch";
+    url = "https://st.suckless.org/patches/alpha/st-alpha-${version}.diff";
+    sha256 = "18iw0bzmagcchlf5m5dfvdryn47kpdbcs1j1waq8vl1w2wvcg5al";
+  };
+
+  clipboardPatch = fetchpatch {
+    name = "clipboard.patch";
+    url = "https://st.suckless.org/patches/clipboard/st-clipboard-${version}.diff";
+    sha256 = "0gdjgzg2a98fph4sn4w210p39401mm4imkrllfyhc836bjyhi5pc";
+  };
+
+  hidecursorPatch = fetchpatch {
+    name = "hidecursor.patch";
+    url = "https://st.suckless.org/patches/hidecursor/st-hidecursor-${version}.diff";
+    sha256 = "02b4h375c2vd79f7cagki5fnx1ipygywlxn25c62kg529d7zfck0";
+  };
+
+  patches = optional withAlpha alphaPatch
+    ++ optional withClipboard clipboardPatch
+    ++ optional withHidecursor hidecursorPatch
+    ++ patches';
 
   configFile = optionalString (conf!=null) (writeText "config.def.h" conf);
   preBuild = optionalString (conf!=null) "cp ${configFile} config.def.h";
@@ -29,7 +52,7 @@ in stdenv.mkDerivation rec {
     homepage = https://st.suckless.org/;
     description = "Simple Terminal for X from Suckless.org Community";
     license = licenses.mit;
-    maintainers = with maintainers; [viric andsild];
+    maintainers = with maintainers; [viric andsild koral];
     platforms = platforms.linux;
   };
 }
