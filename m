From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: game dev tycoon doesn't work
Date: Tue, 02 Jan 2018 10:35:26 +0000
Message-ID: <33218.c354738873@nixpkgs.nixlore.dev>
In-Reply-To: <33218@nixpkgs.nixlore.dev>
References: <33218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33218#issuecomment-354738873
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. I managed to start it. The problem was that, the startup script start.sh contained the following lines:
```
  LD_LIBRARY_PATH=./steamIntegration/64
  export LD_LIBRARY_PATH
  paths=(
    "/lib/x86_64-linux-gnu/libudev.so.0" # Ubuntu, Xubuntu, Mint
    "/usr/lib64/libudev.so.0" # SUSE, Fedora
  )
  for i in "${paths[@]}"
  do
    if [ -f $i ]
    then
      ln -sf "$i" ./steamIntegration/64/libudev.so.1
      break
    fi
  done
  exec ./gamedevtycoon64-bin $@
```

First of all it resets LD_LIBRARY_PATH, and libX11 is found using LD_LIBRARY_PATH. Secondly it does some strange things symlinking libudev.so.0 to libudev.so.1. I don't know why.

I changed the script so it prepends instead of replace LD_LIBRARY_PATH. And doesn't do any magic with libudev. Even after that libudev failed to load. Therefore I changed runtime-wrapped.nix:

```
diff --git a/pkgs/games/steam/runtime-wrapped.nix b/pkgs/games/steam/runtime-wrapped.nix
index 73c3ccf6375..0a86f5c4c4d 100644
--- a/pkgs/games/steam/runtime-wrapped.nix
+++ b/pkgs/games/steam/runtime-wrapped.nix
@@ -35,21 +36,21 @@ let
     expat
     dbus
     cups
     libcap
     SDL2
     libusb1
     dbus_glib
     libav
     atk
     # Only libraries are needed from those two
-    libudev0-shim
+    libudev
     networkmanager098
 
     # Verified games requirements
     xlibs.libXmu
     xlibs.libxcb
     mesa_glu
     libuuid
     libogg
     libvorbis
     SDL
@@ -82,20 +83,21 @@ let
   overridePkgs = with pkgs; [
     libgpgerror
     libpulseaudio
     alsaLib
     openalSoft
     libva
     vulkan-loader
     gcc.cc
     nss
     nspr
+    libudev
   ];
 
   ourRuntime = if runtimeOnly then []
                else if nativeOnly then runtimePkgs ++ overridePkgs
                else overridePkgs;
   steamRuntime = lib.optional (!nativeOnly) steam-runtime;
 
   allPkgs = ourRuntime ++ steamRuntime;
 
 in stdenv.mkDerivation rec {
```

I don't know what is the difference between libudev and libudev0-shim. And what the lines I changes really mean. But now Game Dev Tycoon works.
