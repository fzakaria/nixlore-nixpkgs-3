From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.docling-slim: clarify disabled LaTeX test
Date: Sat, 07 Nov 2026 13:14:16 +0000
Message-ID: <584476.patch.71145837b9b7@nixpkgs.nixlore.dev>
In-Reply-To: <584476@nixpkgs.nixlore.dev>
References: <584476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584476/commits/71145837b9b7359ef8982f3e6c094a1258bf0b45
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (mistral-5-flash)
---
 pkgs/development/python-modules/docling-slim/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-slim/default.nix b/pkgs/development/python-modules/docling-slim/default.nix
index ab1ed49f00bf..e16c32934a2f 100644
--- a/pkgs/development/python-modules/docling-slim/default.nix
+++ b/pkgs/development/python-modules/docling-slim/default.nix
@@ -368,8 +368,7 @@ buildPythonPackage (finalAttrs: {
     "test_silent_slide_video_keeps_its_frames"
     "test_slide_video_and_audio_are_transcribed"
 
-    # The DocLang ground truth does not match the output of the packaged doclang, probably due
-    # 0.11 doclang bump. revisit on next doclang bump
+    # The DocLang 0.10 ground truth does not match the DocLang 0.11 output of docling-core
     "test_e2e_latex_conversions"
 
     # The sandbox pins OMP_NUM_THREADS=1, while the test expects the built-in default of 4
