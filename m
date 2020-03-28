From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! wolf-spectrum: init at 1.0.0
Date: Sat, 28 Mar 2020 09:23:45 +0000
Message-ID: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
In-Reply-To: <83579@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579/commits/eeab23f7aff1f4ed8afa50ece46ba96852faee6d
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/wolf-spectrum/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
index f5a1fa21af2d..e111b1629305 100644
--- a/pkgs/applications/audio/wolf-spectrum/default.nix
+++ b/pkgs/applications/audio/wolf-spectrum/default.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation rec {
     mkdir -p $out/lib/vst
     mkdir -p $out/bin/
     cp -r bin/wolf-spectrum.lv2    $out/lib/lv2/
-    #cp -r bin/wolf-spectrum-dssi*  $out/lib/dssi/
     cp -r bin/wolf-spectrum-vst.so $out/lib/vst/
     cp -r bin/wolf-spectrum        $out/bin/
   '';
@@ -51,6 +50,6 @@ stdenv.mkDerivation rec {
     description = "Real-time 2D spectrogram plugin (LV2, VST and Jack)";
     license = licenses.gpl3Plus;
     maintainers = [ maintainers.matthiasbeyer ];
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    platforms = platforms.linux;
   };
 }
