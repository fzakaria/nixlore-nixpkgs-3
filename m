From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome can't read alsa.conf / audio playback fails
Date: Thu, 01 Aug 2019 13:59:13 +0000
Message-ID: <65725.c517300053@nixpkgs.nixlore.dev>
In-Reply-To: <65725@nixpkgs.nixlore.dev>
References: <65725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65725#issuecomment-517300053
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted this fix, but Chrome is not a happy camper

```patch
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index b0ae61c761d..2f21484e32a 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -129,6 +129,10 @@ in stdenv.mkDerivation rec {
       patchelf --set-rpath $rpath $elf
       patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $elf
     done
+
+    # Let the audio sandbox read alsa.conf
+    # We can't use ${alsaLib}/share/alsa/ because that string is longer than the one we're replacing
+    sed -i -e 's,/usr/share/alsa/,/nix/store/\x00\x00\x00\x00\x00,g' $out/share/google/$appname/chrome
   '';

   meta = {
```

```
[1:4:0801/135507.441816:ERROR:render_media_log.cc(27)] MediaEvent: MEDIA_ERROR_LOG_ENTRY {"error":"audio render error"}
[1:1:0801/135507.442259:ERROR:render_media_log.cc(27)] MediaEvent: PIPELINE_ERROR AUDIO_RENDERER_ERROR
[1:4:0801/135508.191290:ERROR:render_media_log.cc(27)] MediaEvent: MEDIA_ERROR_LOG_ENTRY {"error":"audio render error"}
[1:1:0801/135508.274973:ERROR:render_media_log.cc(27)] MediaEvent: PIPELINE_ERROR AUDIO_RENDERER_ERROR
```
