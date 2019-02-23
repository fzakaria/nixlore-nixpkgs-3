From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmfs: init at 201902
Date: Sat, 23 Feb 2019 14:11:17 +0000
Message-ID: <56132.rc259580202@nixpkgs.nixlore.dev>
In-Reply-To: <56132.rc259497292@nixpkgs.nixlore.dev>
References: <56132@nixpkgs.nixlore.dev> <56132.rc259497292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56132#discussion_r259580202
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmfs/default.nix b/pkgs/applications/window-managers/wmfs/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # XFT doesn't quite work for some reason
> +  configurePhase = ''
> +    ./configure \
> +    --without-xft \
> +    --prefix $out \
> +    --xdg-config-dir $out/etc \
> +    --man-prefix $out/share
> +  '';

ok here is how I got it to work:
```diff
diff --git a/pkgs/applications/window-managers/wmfs/default.nix b/pkgs/applications/window-managers/wmfs/default.nix
index 97a45fe59ad..03c5a39ea4d 100644
--- a/pkgs/applications/window-managers/wmfs/default.nix
+++ b/pkgs/applications/window-managers/wmfs/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchFromGitHub, gnumake,
-  libX11, libXinerama, libXrandr, libXpm, imlib2 }:
+  libX11, libXinerama, libXrandr, libXpm, libXft, imlib2 }:
 stdenv.mkDerivation rec
 {
   name = "wmfs-${version}";
@@ -19,15 +19,16 @@ stdenv.mkDerivation rec
     libXinerama
     libXrandr
     libXpm
+    libXft
   ];
-  # XFT doesn't quite work for some reason
-  configurePhase = ''
-    ./configure \
-    --without-xft \
-    --prefix $out \
-    --xdg-config-dir $out/etc \
-    --man-prefix $out/share
+  preConfigure = ''
+    sed -i s/-lxft/-lXft/g configure
   '';
+  makeFlags = [
+    "PREFIX=${placeholder "out"}"
+    "XDG_CONFIG_DIR=${placeholder "out"}/etc/xdg"
+    "MANPREFIX=${placeholder "out"}/share/man"
+  ];
   meta = {
     description = "Window manager from scratch";
     license = stdenv.lib.licenses.bsd2;
```
