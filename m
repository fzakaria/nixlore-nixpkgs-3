From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/70] [Staging] xorg: updates and cleanup
Date: Fri, 11 Jan 2019 04:15:53 +0000
Message-ID: <53127.c453372805@nixpkgs.nixlore.dev>
In-Reply-To: <53127@nixpkgs.nixlore.dev>
References: <53127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53127#issuecomment-453372805
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd think this would fix `xorg.xcursorthemes`

```diff
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 2f881d7f8f8..88561056989 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -1586,7 +1586,7 @@ lib.makeScope newScope (self: with self; {
     meta.platforms = stdenv.lib.platforms.unix;
   }) {};
 
-  xcursorthemes = callPackage ({ stdenv, pkgconfig, fetchurl, libXcursor }: stdenv.mkDerivation {
+  xcursorthemes = callPackage ({ stdenv, pkgconfig, utilmacros, xcursorgen, fetchurl, libXcursor, xorgproto }: stdenv.mkDerivation {
     name = "xcursor-themes-1.0.5";
     builder = ./builder.sh;
     src = fetchurl {
@@ -1594,8 +1594,8 @@ lib.makeScope newScope (self: with self; {
       sha256 = "0whjiq6d5z4z75zh37pji6llfcyrg6q3mg9zx5zqyncnj39q30xf";
     };
     hardeningDisable = [ "bindnow" "relro" ];
-    nativeBuildInputs = [ pkgconfig ];
-    buildInputs = [ libXcursor ];
+    nativeBuildInputs = [ pkgconfig utilmacros xcursorgen ];
+    buildInputs = [ libXcursor xorgproto ];
     meta.platforms = stdenv.lib.platforms.unix;
   }) {};
```
