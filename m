From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xkb-switch: Update
Date: Sat, 03 Jan 2015 23:51:06 +0000
Message-ID: <5566.patch.75e211b102a0@nixpkgs.nixlore.dev>
In-Reply-To: <5566@nixpkgs.nixlore.dev>
References: <5566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5566/commits/75e211b102a086aca495f0448d3ffc272dfa7274
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xkb-switch/default.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/X11/xkb-switch/default.nix b/pkgs/tools/X11/xkb-switch/default.nix
index 0fc49038efee..4afa56f7fe27 100644
--- a/pkgs/tools/X11/xkb-switch/default.nix
+++ b/pkgs/tools/X11/xkb-switch/default.nix
@@ -1,22 +1,24 @@
 { stdenv, fetchgit, cmake, libX11 }:
 
 stdenv.mkDerivation rec {
-  name = "xkb-switch-1.2";
+  name = "xkb-switch-${version}";
+  version = "1.3.1";
 
   src = fetchgit {
     url = https://github.com/ierton/xkb-switch.git;
-    rev = "4c90511ecf2cacc040c97f034a13254c3fa9dfef";
-    sha256 = "1jxya67v1qnvbzd0cd5gj7xrwvxyfy1rpa70l8p30p9cmw3ahk41";
+    rev = "351c84370ad0fa4aaaab9a32817859b1d5fb2a11";
+    sha256 = "0ilj3amwidi7imjvi8hr62y7j8zl809r5xhs7kv816773x32gpxq";
   };
 
   buildInputs = [ cmake libX11 ];
 
-  meta = {
-    description = "Switch X layouts from the command line";
-    homepage = https://github.com/ierton/xkb-switch.git;
-    maintainers = with stdenv.lib.maintainers; [smironov];
-    platforms = stdenv.lib.platforms.gnu;
-    license = "BSD";
+  meta = with stdenv.lib; {
+    description = "Switch your X keyboard layouts from the command line";
+
+    homepage = https://github.com/ierton/xkb-switch;
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ smironov ];
+    platforms = platforms.linux;
   };
 }
 
