From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gthumb does not play videos
Date: Sun, 15 Jul 2018 13:29:58 +0000
Message-ID: <43551.c405092213@nixpkgs.nixlore.dev>
In-Reply-To: <43551@nixpkgs.nixlore.dev>
References: <43551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43551#issuecomment-405092213
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added gst-plugins-good/bad/ugly to gthumb and rebuilt.

```patch
diff --git a/pkgs/applications/graphics/gthumb/default.nix b/pkgs/applications/graphics/gthumb/default.nix
index 7dc69bceda9..028ffcb6ef0 100644
--- a/pkgs/applications/graphics/gthumb/default.nix
+++ b/pkgs/applications/graphics/gthumb/default.nix
@@ -18,6 +18,9 @@ in stdenv.mkDerivation rec {
 
   buildInputs = with gnome3; [
     glib gtk gsettings-desktop-schemas gst_all_1.gstreamer gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
     exiv2 libjpeg libtiff libraw libsoup libsecret libchamplain
     librsvg libwebp json-glib webkitgtk lcms2 defaultIconTheme
   ];
```

Tried the same .mp4 video (H.264 - MPEG-4 AVC (part 10)). Now I see media info in gthumb and am able to play/pause the video. But there is only audio, no picture! Totem player (gstreamer based) plays it fine.
