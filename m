From: "Alex Kholodniak" <alexandrkholodniak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.unstructured: enable langdetect-rs tests
Date: Sun, 27 Dec 2026 16:38:22 +0000
Message-ID: <608126.patch.4110f039dcf4@nixpkgs.nixlore.dev>
In-Reply-To: <608126@nixpkgs.nixlore.dev>
References: <608126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608126/commits/4110f039dcf456032268b12e16e192c58094e0ec
X-GitHub-Login: kholdrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/unstructured/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index 1464e897e1fa..9286c5db79cf 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -60,6 +60,7 @@
 
   # tests
   freezegun,
+  langdetect-rs,
   networkx,
   pandoc,
   pydantic,
@@ -193,6 +194,7 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     freezegun
+    langdetect-rs
     networkx
     pandoc
     pydantic
@@ -234,8 +236,6 @@ buildPythonPackage (finalAttrs: {
     "test_unstructured/metrics/test_table_detection_metrics.py"
     "test_unstructured/metrics/test_table_structure.py"
     "test_unstructured/metrics/test_text_extraction.py"
-    # need langdetect-rs, which is not packaged
-    "test_unstructured/partition/common/test_lang.py"
     # need soffice from libreoffice
     "test_unstructured/partition/test_doc.py"
     "test_unstructured/partition/test_ppt.py"
