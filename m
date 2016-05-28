From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot build inkscape on osx
Date: Sat, 28 May 2016 18:42:47 +0000
Message-ID: <15768.c222323460@nixpkgs.nixlore.dev>
In-Reply-To: <15768@nixpkgs.nixlore.dev>
References: <15768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15768#issuecomment-222323460
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems like cairo should propagate some of those dependencies. Perhaps this?

``` diff
diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
index f6f0a0d..978e6aa 100644
--- a/pkgs/development/libraries/cairo/default.nix
+++ b/pkgs/development/libraries/cairo/default.nix
@@ -25,17 +25,19 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkgconfig
     libiconv
-  ] ++ libintlOrEmpty ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
-    CoreGraphics
-    ApplicationServices
-    Carbon
-  ]);
+  ] ++ libintlOrEmpty;

   propagatedBuildInputs =
     with xorg; [ libXext fontconfig expat freetype pixman zlib libpng libXrender ]
     ++ optionals xcbSupport [ libxcb xcbutil ]
     ++ optional gobjectSupport glib
     ++ optional glSupport mesa_noglu
+    ++ optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+        CoreGraphics
+        ApplicationServices
+        Carbon
+      ])
+
     ; # TODO: maybe liblzo but what would it be for here?

   configureFlags = if stdenv.isDarwin then [
```
