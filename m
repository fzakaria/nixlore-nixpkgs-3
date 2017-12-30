From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Sat, 30 Dec 2017 23:15:20 +0000
Message-ID: <33218.c354573988@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-354573988
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I tried that:
```
$ git diff -U10
diff --git a/pkgs/games/steam/runtime-wrapped.nix b/pkgs/games/steam/runtime-wrapped.nix
index 73c3ccf6375..4a8e88e939f 100644
--- a/pkgs/games/steam/runtime-wrapped.nix
+++ b/pkgs/games/steam/runtime-wrapped.nix
@@ -8,20 +8,21 @@ assert !(nativeOnly && runtimeOnly);
 let
   runtimePkgs = with pkgs; [
     # Required
     glib
     gtk2
     bzip2
     zlib
     gdk_pixbuf
 
     # Without these it silently fails
+    xlibs.libX11
     xlibs.libXinerama
     xlibs.libXdamage
     xlibs.libXcursor
     xlibs.libXrender
     xlibs.libXScrnSaver
     xlibs.libXxf86vm
     xlibs.libXi
     xlibs.libSM
     xlibs.libICE
     gnome2.GConf
```

But it didn't help.
