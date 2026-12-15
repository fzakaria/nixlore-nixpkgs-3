From: "Cody Allen" <cody@crumpy.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/jellyfin: respect transcoding.deleteSegments and change default
Date: Tue, 15 Dec 2026 12:47:40 +0000
Message-ID: <602757.patch.af75e64d0042@nixpkgs.nixlore.dev>
In-Reply-To: <602757@nixpkgs.nixlore.dev>
References: <602757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602757/commits/af75e64d0042d360d09f642139d626d2ab6d8dcc
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The jellyfin module has a `transcoding.deleteSegments` option, but it looks like it has always been ignored. This updates the module to populate the corresponding `EnableSegmentDeletion` tag in the generated configuration.

The `transcoding.deleteSegments` option previously had an ignored default value of `true` while Jellyfin [defaults to false](https://github.com/jellyfin/jellyfin/blob/645b8138e9a5619627a0a14fbdd4e9187b23d749/MediaBrowser.Model/Configuration/EncodingOptions.cs#L26) for `EnableSegmentDeletion`. To prevent a change in behavior and to line up with Jellyfin defaults, I've changed the option default value to `false`.
---
 nixos/modules/services/misc/jellyfin.nix | 3 ++-
 nixos/tests/jellyfin.nix                 | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
index 7859144c81ae..10f891999314 100644
--- a/nixos/modules/services/misc/jellyfin.nix
+++ b/nixos/modules/services/misc/jellyfin.nix
@@ -52,6 +52,7 @@ let
       <EncodingThreadCount>${
         if cfg.transcoding.threadCount != null then toString cfg.transcoding.threadCount else "-1"
       }</EncodingThreadCount>
+      <EnableSegmentDeletion>${boolToString cfg.transcoding.deleteSegments}</EnableSegmentDeletion>
       <EnableThrottling>${boolToString cfg.transcoding.throttleTranscoding}</EnableThrottling>
       <EnableTonemapping>${boolToString cfg.transcoding.enableToneMapping}</EnableTonemapping>
       <EnableSubtitleExtraction>${boolToString cfg.transcoding.enableSubtitleExtraction}</EnableSubtitleExtraction>
@@ -314,7 +315,7 @@ in
 
         deleteSegments = mkOption {
           type = bool;
-          default = true;
+          default = false;
           description = ''
             Delete transcoding segments when finished.
           '';
diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index 3c89460ff18c..94fea1aee8fc 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -177,6 +177,7 @@
           assert config.get("H264Crf") == 23, f"H264 CRF: expected 23, got '{config.get('H264Crf')}'"
           assert config.get("H265Crf") == 26, f"H265 CRF: expected 26, got '{config.get('H265Crf')}'"
           assert config.get("EnableTonemapping") == False, f"Tone mapping: expected False, got '{config.get('EnableTonemapping')}'"
+          assert config.get("EnableSegmentDeletion") == True, f"Segment deletion: expected True, got '{config.get('EnableSegmentDeletion')}'"
           assert config.get("EnableThrottling") == False, f"Throttling: expected False, got '{config.get('EnableThrottling')}'"
           assert config.get("EnableSubtitleExtraction") == False, f"Subtitle extraction: expected False, got '{config.get('EnableSubtitleExtraction')}'"
 
