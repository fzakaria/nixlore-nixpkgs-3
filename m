From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jetbrains IDEs don't use user cursor theme
Date: Thu, 24 Jan 2019 20:46:49 +0000
Message-ID: <50344.c457350154@nixpkgs.nixlore.dev>
In-Reply-To: <50344@nixpkgs.nixlore.dev>
References: <50344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50344#issuecomment-457350154
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried

```patch
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -49,7 +49,7 @@ let drv = stdenv.mkDerivation rec {
     stdenv.cc.cc stdenv.cc.libc glib libxml2 libav_0_8 ffmpeg libxslt libGL
     alsaLib fontconfig freetype pango gtk2 cairo gdk_pixbuf atk
   ] ++ (with xorg; [
-    libX11 libXext libXtst libXi libXp libXt libXrender libXxf86vm
+    libX11 libXcursor libXext libXtst libXi libXp libXt libXrender libXxf86vm
   ]));

   passthru.home = drv;
```

and confirmed it got included in `/nix/store/bp5m0f8k88d088cx40n17mnv4cdwib05-jetbrainsjdk-152b1248.6/bin/java`, but unfortunately it did not change anything.
