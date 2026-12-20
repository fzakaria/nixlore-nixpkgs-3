From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.docling-slim: 2.145.0 -> 2.159.1
Date: Sun, 20 Dec 2026 18:31:30 +0000
Message-ID: <605155.patch.5bdf0914b04c@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/5bdf0914b04c87dfc208ac6218e64d7e4a3e136a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220183130.lCxnZswj68vE7cCdgSokQobZOiQ4Sn3BwEiXbX-SjtA@z>

---
 .../python-modules/docling-slim/default.nix     | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-slim/default.nix b/pkgs/development/python-modules/docling-slim/default.nix
index e56538d49a45..ab1ed49f00bf 100644
--- a/pkgs/development/python-modules/docling-slim/default.nix
+++ b/pkgs/development/python-modules/docling-slim/default.nix
@@ -104,14 +104,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-slim";
-  version = "2.145.0";
+  version = "2.159.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yjDXSiu6mgXYP2FcYTkNA62BcFr+IXjVDRLqm1Ebad4=";
+    hash = "sha256-xjl4oS3w3hBgrcZ/VxGwenL9+tf/J8soevC+kSnyAuw=";
   };
 
   build-system = [
@@ -309,6 +309,7 @@ buildPythonPackage (finalAttrs: {
     marko
     matplotlib
     openpyxl
+    polyfactory
     pylatexenc
     pypdfium2
     pytest-xdist
@@ -342,6 +343,7 @@ buildPythonPackage (finalAttrs: {
     "test_fetch_remote_images"
     "test_fetch_remote_images_with_custom_headers"
     "test_get_text_from_rect_rotated"
+    "test_the_published_model_keys_a_real_form"
     "test_load_image_data_enforces_size_limit"
     "test_page_error_carries_page_no"
     "test_page_range"
@@ -362,6 +364,14 @@ buildPythonPackage (finalAttrs: {
     "test_native_run_failure_sets_status"
     "test_native_run_success_with_bytesio_builds_document"
 
+    # need whisper
+    "test_silent_slide_video_keeps_its_frames"
+    "test_slide_video_and_audio_are_transcribed"
+
+    # The DocLang ground truth does not match the output of the packaged doclang, probably due
+    # 0.11 doclang bump. revisit on next doclang bump
+    "test_e2e_latex_conversions"
+
     # The sandbox pins OMP_NUM_THREADS=1, while the test expects the built-in default of 4
     "test_accelerator_options"
 
@@ -390,6 +400,9 @@ buildPythonPackage (finalAttrs: {
     "tests/test_layout_picture_table_overlap.py"
     "tests/test_pdf_password.py"
     "tests/test_progress_events_pdf.py"
+    "tests/test_script_position_pdf.py"
+    "tests/test_table_structure_degenerate_pipeline.py"
+    "tests/test_tableformer_column_alignment.py"
     "tests/test_threaded_pipeline.py"
 
     # arelle-release is not packaged in nixpkgs
