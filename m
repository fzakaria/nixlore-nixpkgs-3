From: "Axiomatic-" <Axiomatic-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flash plugin via PPAPI -> NPAPI: how should I add this package?
Date: Mon, 02 Nov 2015 08:10:22 +0000
Message-ID: <10591.c152947433@nixpkgs.nixlore.dev>
In-Reply-To: <10591@nixpkgs.nixlore.dev>
References: <10591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10591#issuecomment-152947433
X-GitHub-Login: Axiomatic-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So applied that patch to the chromium package. Within my own default.nix I did:

``` patch
diff --git a/pkgs/applications/networking/browsers/mozilla-plugins/fresh-player-plugin/default.nix b/pkgs/applications/networking/browsers/mozilla-plugins/fresh-player-plugin/default.nix
index befca8b..897b060 100644
--- a/pkgs/applications/networking/browsers/mozilla-plugins/fresh-player-plugin/default.nix
+++ b/pkgs/applications/networking/browsers/mozilla-plugins/fresh-player-plugin/default.nix
@@ -2,6 +2,7 @@
 fetchFromGitHub, 
 alsaLib,
 cmake,
+chromium,
 openssl,
 pango,
 pkgconfig,
@@ -31,20 +32,21 @@ stdenv.mkDerivation rec {
   };

   buildPhase = ''
-#    "cmake -DCMAKE_BUILD_TYPE=RelWithDebInfo .."
-    "make"
+    make
   '';

   installPhase = ''
     mkdir -p "$out/lib/mozilla/plugins"
     cp libfreshwrapper-flashplayer.so "$out/lib/mozilla/plugins"
-    
     mkdir -p "$out/share/${name}/plugin"
     ln -s "$out/lib/mozilla/plugins/libfreshwrapper-flashplayer.so" "$out/share/${name}/plugin"
+    mkdir -p "$out/lib/pepperflashplugin-nonfree"
+    ln -s "${chromium.plugins.flash}/lib/libpepflashplayer.so" "$out/lib/pepperflashplugin-nonfree"
   '';

   buildInputs = [
-    alsaLib cmake openssl pango pkgconfig ragel glib libevent gtk2 libXrandr libXrender libXcursor libv4l ffmpeg libva libvdpau libdrm libpulseaudio mesa
+    alsaLib cmake chromium openssl pango pkgconfig ragel glib libevent gtk2 libXrandr libXrender libXcursor libv4l ffmpeg libva libvdpau libdrm libpulseaudio mesa
   ];

   meta = with stdenv.lib; {
```

The issue is the plugin still cannot locate `libpepflashplayer.so`. I am not sure why it fails to find `libpepflashplayer.so` I guess I am not doing something right; however, according to [`config_pepperflash.c`](https://github.com/i-rinat/freshplayerplugin/blob/master/src/config_pepperflash.c#L32) the path `/usr/lib/pepperflashplugin-nonfree` should be searched. So I am unsure on what I am doing wrong. Do you know perhaps?
