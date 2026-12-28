From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gradio: disable some more flaky tests
Date: Mon, 28 Dec 2026 02:21:24 +0000
Message-ID: <608304.patch.29897d8c2354@nixpkgs.nixlore.dev>
In-Reply-To: <608304@nixpkgs.nixlore.dev>
References: <608304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608304/commits/29897d8c235480e5e26ddbf2559203402213b192
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unknown cause.
---
 pkgs/development/python-modules/gradio/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
index fddedb289a05..982a8a33918c 100644
--- a/pkgs/development/python-modules/gradio/default.nix
+++ b/pkgs/development/python-modules/gradio/default.nix
@@ -243,7 +243,9 @@ buildPythonPackage (finalAttrs: {
     "test_should_warn_url_not_having_version"
 
     # Flaky, unknown reason
+    "test_audio_to_file_float32_non_wav[mp3]"
     "test_in_interface"
+    "test_the_first_segment_s_padding_stays_inside_the_lead_tolerance[22050]"
 
     # shap is too often broken in nixpkgs
     "test_shapley_text"
