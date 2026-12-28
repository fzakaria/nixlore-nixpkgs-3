From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: elaborate on ffmpeg-related flaky tests
Date: Mon, 28 Dec 2026 14:17:18 +0000
Message-ID: <608512.patch.f84bcc3a43d2@nixpkgs.nixlore.dev>
In-Reply-To: <608512@nixpkgs.nixlore.dev>
References: <608512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608512/commits/f84bcc3a43d2070d0e47f07743e196e36db54db3
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See discussion in https://github.com/NixOS/nixpkgs/pull/608304.
---
 pkgs/development/python-modules/gradio/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index 982a8a33918c..6de2481108d9 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -243,8 +243,12 @@ buildPythonPackage (finalAttrs: {
     "test_should_warn_url_not_having_version"
 
     # Flaky, unknown reason
-    "test_audio_to_file_float32_non_wav[mp3]"
     "test_in_interface"
+
+    # Flaky, due to ffmpeg, known prolematic on ffmpeg 9.1
+    # Possible fixes in:
+    # https://github.com/FFmpeg/FFmpeg/commit/c31a781412a3aa801cc0997ba001177f258f4d80
+    "test_audio_to_file_float32_non_wav[mp3]"
     "test_the_first_segment_s_padding_stays_inside_the_lead_tolerance[22050]"
 
     # shap is too often broken in nixpkgs
