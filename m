From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xpra: fails to attach on KDE Plasma
Date: Fri, 22 May 2020 06:54:06 +0000
Message-ID: <88035.c632523524@nixpkgs.nixlore.dev>
In-Reply-To: <88035@nixpkgs.nixlore.dev>
References: <88035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88035#issuecomment-632523524
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I bumped xpra to 4.0.1 in a PR, so that should apply cleanly (I can do that in a bit).
> 
> I'm still concerned about what's going on with XDG. It seems all that is necessary to "fix" the problem is to override the XDG_DATA_DIRS
> 
> ```
> export XDG_DATA_DIRS=/home/mjlbach/.local/share/flatpak/exports/share:/var/lib/flatpak/exports/share:/home/mjlbach/.nix-profile/share:/etc/profiles/per-user/mjlbach/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
> ```
> 
> I'm contemplating just bisecting the envvars to see what is causing the issue... It would be great if it's an upstream problem, but I wonder if something about nix is exposing that.

I've been doing that, but it isn't quite working yet
```diff
diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
index 0d989fccb02..1aa5bd02937 100644
--- a/pkgs/tools/X11/xpra/default.nix
+++ b/pkgs/tools/X11/xpra/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchurl, callPackage, substituteAll, python3, pkgconfig, writeText
+{ stdenv, lib, fetchurl, fetchpatch, callPackage, substituteAll, python3, pkgconfig, writeText
 , xorg, gtk3, glib, pango, cairo, gdk-pixbuf, atk
 , wrapGAppsHook, xorgserver, getopt, xauth, utillinux, which
 , ffmpeg_4, x264, libvpx, libwebp, x265
@@ -10,6 +10,12 @@ with lib;
 
 let
   inherit (python3.pkgs) cython buildPythonApplication;
+  r26442 = fetchpatch {
+    url = "https://xpra.org/trac/changeset/26442/xpra?format=diff&new=26442";
+    name = "r26442.patch";
+    stripLen = 3;
+    sha256 = "00r7aplskj5rv7s8lyrrcphcsphbg9bzbkbjbk2xs2kxgbc7k3ch";
+  };
 
   xf86videodummy = xorg.xf86videodummy.overrideDerivation (p: {
     patches = [
@@ -43,6 +49,7 @@ in buildPythonApplication rec {
       inherit (xorg) xkeyboardconfig;
     })
     ./fix-41106.patch
+    r26442
   ];
 
   postPatch = ''
