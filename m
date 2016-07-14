From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Thu, 14 Jul 2016 15:31:51 +0000
Message-ID: <16752.c232700738@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232700738
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I tested the emulator. It needs this patch to work (on top of this PR):

``` patch
diff --git a/pkgs/applications/editors/android-studio/default.nix b/pkgs/applications/editors/android-studio/default.nix
index 2f45dd3..55e69c6 100644
--- a/pkgs/applications/editors/android-studio/default.nix
+++ b/pkgs/applications/editors/android-studio/default.nix
@@ -8,13 +8,19 @@
 , coreutils
 , fetchurl
 , findutils
+, file
 , git
+, glxinfo
 , gnugrep
 , gnutar
 , gzip
 , jdk
+, libpulseaudio
+, libX11
 , libXrandr
+, pciutils
 , makeWrapper
+, setxkbmap
 , stdenv
 , unzip
 , which
@@ -51,11 +57,20 @@ let
         # Runtime stuff
         git

+        # For android system emulator
+        file
+        pciutils
+        glxinfo
+
       ]}" --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [
         # aapt wants libz.so.1
         zlib
         # Support multiple monitors
         libXrandr
+
+        # For android system emulator
+        libpulseaudio
+        libX11
       ]}"
     '';
     src = fetchurl {
@@ -68,6 +83,9 @@ let
     name = "android-studio-fhs-env";
     multiPkgs = pkgs: [
       pkgs.stdenv.cc.cc.lib
+
+      # For android system emulator
+      setxkbmap
     ];
   };
```

(I guess that change is somewhat out of topic for this PR (or at least the current commit), but I thought I'd mention it.)
