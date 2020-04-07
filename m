From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dia:_2017-06-22_=E2=86=92_2020-04-07?=
Date: Tue, 07 Apr 2020 08:40:43 +0000
Message-ID: <84555.c610257703@nixpkgs.nixlore.dev>
In-Reply-To: <84555@nixpkgs.nixlore.dev>
References: <84555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84555#issuecomment-610257703
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On darwin this fails with
```
2020-04-07 04:35:09.971 dia[70685:3631021] *** WARNING: Method userSpaceScaleFactor in class NSView is deprecated on 10.7 and later. It should not be used in new applications. Use convertRectToBacking: instead. 

** (dia:70685): WARNING **: 04:35:10.471: Unable to find object type: GRAFCET - Step

** (dia:70685): WARNING **: 04:35:10.471: Unable to find object type: GRAFCET - Step

<many similar warnings>

** (dia:70685): WARNING **: 04:35:10.564: Unable to find object type: Flowchart - Predefined Process

** (dia:70685): WARNING **: 04:35:10.564: Unable to find object type: Standard - Box

** (dia:70685): CRITICAL **: 04:35:10.574: Couldn't find standard objects when looking for object-libs in '/nix/store/jbwri07nqs0qcybyv576rfr12id4n08v-dia-unstable-2020-04-07/lib/dia/'; exiting...
```
I came up with a following workaround:
```diff
diff --git a/pkgs/applications/graphics/dia/default.nix b/pkgs/applications/graphics/dia/default.nix
index 6eee16145a7..5acba6f5895 100644
--- a/pkgs/applications/graphics/dia/default.nix
+++ b/pkgs/applications/graphics/dia/default.nix
@@ -58,6 +58,12 @@ stdenv.mkDerivation {
       build-aux/post-install.py
   '';
 
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    for dylib in "$out"/lib/dia/*.dylib; do
+      ln "''${dylib}" "''${dylib%.*}.so"
+    done
+  '';
+
   meta = with stdenv.lib; {
     description = "GNOME Diagram drawing software";
     homepage = "https://wiki.gnome.org/Apps/Dia";
```
After that dia launches it is more or less usable, except for some rendering problems:
https://user-images.githubusercontent.com/245573/78648277-c3db4000-7889-11ea-859b-11f19ea44f61.png
