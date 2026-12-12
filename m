From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.whoosh-compat: ignore tests that broke with tantivy 0.27.0
Date: Sat, 12 Dec 2026 17:54:17 +0000
Message-ID: <601443.patch.71e215a8e4b2@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/71e215a8e4b2c0edf94cb889e452df4b9aaf0a09
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/whoosh-compat/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/whoosh-compat/default.nix b/pkgs/development/python-modules/whoosh-compat/default.nix
index 8f612898d8fe..81b1a51a9fc6 100644
--- a/pkgs/development/python-modules/whoosh-compat/default.nix
+++ b/pkgs/development/python-modules/whoosh-compat/default.nix
@@ -39,6 +39,16 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ finalAttrs.passthru.optional-dependencies.tantivy;
 
+  disabledTests = [
+    # Tests do not account for json subpath support, yet
+    "quote-and-backslash-round-trip"
+    "test_json_subpath_multitoken_and"
+    "test_json_subpath_parse_query_fallback_honors_multitoken_and_or"
+    "test_json_subpath_phrase_fallback_slop_is_silently_ignored"
+    "test_json_subpath_phrase_fallback_ignores_multitoken"
+    "test_json_subpath_phrase_slop_and_multitoken"
+  ];
+
   pythonImportsCheck = [ "whoosh_compat" ];
 
   meta = {
