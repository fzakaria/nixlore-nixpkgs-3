From: "Cody Allen" <cody@crumpy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: fix MPEG-2 codec name
Date: Tue, 15 Dec 2026 14:13:48 +0000
Message-ID: <602790.patch.ce51df094361@nixpkgs.nixlore.dev>
In-Reply-To: <602790@nixpkgs.nixlore.dev>
References: <602790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602790/commits/ce51df09436119e18f291670c9533d171611ebd4
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin [uses the codec name mpeg2video](https://github.com/jellyfin/jellyfin/blob/645b8138e9a5619627a0a14fbdd4e9187b23d749/MediaBrowser.MediaEncoding/Encoder/EncoderValidator.cs#L29) as opposed to `mpeg2`. Previously adding `mpeg2` to the decoding codecs was ignored.
---
 nixos/modules/services/misc/jellyfin.nix | 3 ++-
 nixos/tests/jellyfin.nix                 | 2 ++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..aafcfe6b0195 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -259,7 +259,7 @@ in
           type = codecListToType "hardware decoding" [
             "h264"
             "hevc"
-            "mpeg2"
+            "mpeg2video"
             "vc1"
             "vp8"
             "vp9"
@@ -270,6 +270,7 @@ in
           ];
           default = { };
           example = {
+            mpeg2video = true;
             vp9 = true;
             h264 = true;
           };
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 3c89460ff18c..89454a9adddc 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -34,6 +34,7 @@
             h264 = true;
             hevc = true;
             hevc10bit = true;
+            mpeg2video = true;
             vp9 = true;
             hevcRExt10bit = true;
             hevcRExt12bit = true;
@@ -197,6 +198,7 @@
           decoding_codecs = config.get("HardwareDecodingCodecs", [])
           assert "h264" in decoding_codecs, f"h264 should be in HardwareDecodingCodecs, got {decoding_codecs}"
           assert "hevc" in decoding_codecs, f"hevc should be in HardwareDecodingCodecs, got {decoding_codecs}"
+          assert "mpeg2video" in decoding_codecs, f"mpeg2video should be in HardwareDecodingCodecs, got {decoding_codecs}"
           assert "vp9" in decoding_codecs, f"vp9 should be in HardwareDecodingCodecs, got {decoding_codecs}"
 
       # Regression test: the qsv branch used to write the device path to a
