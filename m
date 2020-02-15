From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: 2.81a -> 2.82
Date: Sat, 15 Feb 2020 19:23:55 +0000
Message-ID: <80155.rc379850768@nixpkgs.nixlore.dev>
In-Reply-To: <80155.rc379849686@nixpkgs.nixlore.dev>
References: <80155@nixpkgs.nixlore.dev> <80155.rc379849686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80155#discussion_r379850768
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -75,7 +75,9 @@ stdenv.mkDerivation rec {
>      '';
>  
>    cmakeFlags =
> -    [ "-DWITH_MOD_OCEANSIM=ON"
> +    [
> +      "-DWITH_ALEMBIC=OFF"

Without alembic support:

```
$ nix path-info -Sh /nix/store/zkg5hgzcqfwgypb60mp3wxhqiwimm29s-blender-2.82
/nix/store/zkg5hgzcqfwgypb60mp3wxhqiwimm29s-blender-2.82	477.6M
```

With alembic support:

```
$ nix path-info -Sh /nix/store/6wpcsl2annpgvpcgp5arxzsj06482pil-blender-2.82
/nix/store/6wpcsl2annpgvpcgp5arxzsj06482pil-blender-2.82	487.8M
```

Closure size is higher, but for such application I do not see that as a problem.

I would then suggest something like:

```diff
diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index c14d0cda1df..18c65a912d2 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -9,6 +9,7 @@
 , colladaSupport ? true, opencollada
 , enableNumpy ? false, makeWrapper
 , pugixml, SDL, Cocoa, CoreGraphics, ForceFeedback, OpenAL, OpenGL
+, alembic
 }:
 
 with lib;
@@ -31,6 +32,7 @@ stdenv.mkDerivation rec {
     [ boost ffmpeg gettext glew ilmbase
       freetype libjpeg libpng libsamplerate libsndfile libtiff
       opencolorio openexr openimageio2 openjpeg python zlib fftw jemalloc
+      alembic
       (opensubdiv.override { inherit cudaSupport; })
       tbb
       makeWrapper
@@ -75,9 +77,7 @@ stdenv.mkDerivation rec {
     '';
 
   cmakeFlags =
-    [
-      "-DWITH_ALEMBIC=OFF"
-      "-DWITH_MOD_OCEANSIM=ON"
+    [ "-DWITH_MOD_OCEANSIM=ON"
       "-DWITH_CODEC_FFMPEG=ON"
       "-DWITH_CODEC_SNDFILE=ON"
       "-DWITH_INSTALL_PORTABLE=OFF"
```

It is also possible to make alembic support optional with an explicit option.
