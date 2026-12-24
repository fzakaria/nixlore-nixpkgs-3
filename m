From: "Lukas Steiner" <707897+steinerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: fix missing EncoderPreset in encoding.xml
Date: Thu, 24 Dec 2026 20:56:13 +0000
Message-ID: <607041.patch.df86ae7db216@nixpkgs.nixlore.dev>
In-Reply-To: <607041@nixpkgs.nixlore.dev>
References: <607041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607041/commits/df86ae7db2163073ec01bad7bc58986cdff3cdd1
X-GitHub-Login: steinerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6.3-Astra)
---
 nixos/modules/services/misc/jellyfin.nix | 1 +
 nixos/tests/jellyfin.nix                 | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..9dc1067b8198 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -57,6 +57,7 @@ let
       <EnableSubtitleExtraction>${boolToString cfg.transcoding.enableSubtitleExtraction}</EnableSubtitleExtraction>
       <H264Crf>${toString cfg.transcoding.h264Crf}</H264Crf>
       <H265Crf>${toString cfg.transcoding.h265Crf}</H265Crf>
+      <EncoderPreset>${cfg.transcoding.encodingPreset}</EncoderPreset>
       <EnableHardwareEncoding>${boolToString cfg.transcoding.enableHardwareEncoding}</EnableHardwareEncoding>
       <AllowHevcEncoding>${boolToString cfg.transcoding.hardwareEncodingCodecs.hevc}</AllowHevcEncoding>
       <AllowAv1Encoding>${boolToString cfg.transcoding.hardwareEncodingCodecs.av1}</AllowAv1Encoding>
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 3c89460ff18c..56d9816118b0 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -28,6 +28,7 @@
           deleteSegments = true;
           h264Crf = 23;
           h265Crf = 26;
+          encodingPreset = "veryfast";
           throttleTranscoding = false;
           enableIntelLowPowerEncoding = true;
           hardwareDecodingCodecs = {
@@ -176,6 +177,7 @@
           # Transcoding settings verification
           assert config.get("H264Crf") == 23, f"H264 CRF: expected 23, got '{config.get('H264Crf')}'"
           assert config.get("H265Crf") == 26, f"H265 CRF: expected 26, got '{config.get('H265Crf')}'"
+          assert config.get("EncoderPreset") == "veryfast", f"Encoder preset: expected 'veryfast', got '{config.get('EncoderPreset')}'"
           assert config.get("EnableTonemapping") == False, f"Tone mapping: expected False, got '{config.get('EnableTonemapping')}'"
           assert config.get("EnableThrottling") == False, f"Throttling: expected False, got '{config.get('EnableThrottling')}'"
           assert config.get("EnableSubtitleExtraction") == False, f"Subtitle extraction: expected False, got '{config.get('EnableSubtitleExtraction')}'"
