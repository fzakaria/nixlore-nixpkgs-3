From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] docling-jobkit: 3.9.1 -> 3.11.0
Date: Sun, 20 Dec 2026 18:31:34 +0000
Message-ID: <605155.patch.3a73cb495acb@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/3a73cb495acb9e37ea7d859518256a350c76903f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-jobkit/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-jobkit/default.nix b/pkgs/development/python-modules/docling-jobkit/default.nix
index 57d747d9b687..f1aa006cb05f 100644
--- a/pkgs/development/python-modules/docling-jobkit/default.nix
+++ b/pkgs/development/python-modules/docling-jobkit/default.nix
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-jobkit";
-  version = "3.9.1";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-jobkit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tRws9cRy8zEuy16f/ZTAT99SiAfpVKKtwjnVIa6OLFk=";
+    hash = "sha256-elKaVNfNsLV7yp0dytK7eZmGH0NvuBp9qqQ0l7lmIyI=";
   };
 
   build-system = [
@@ -137,6 +137,7 @@ buildPythonPackage (finalAttrs: {
     "test_convert_url"
     "test_convert_warmup"
     "test_convert_with_callbacks"
+    "test_convert_documents_passes_normalized_page_range"
     "test_replicated_convert"
     "test_threaded_request_reaches_conversion"
 
@@ -144,6 +145,7 @@ buildPythonPackage (finalAttrs: {
     # dependencies are not packaged in nixpkgs
     "test_builtin_source_connectors_registered"
     "test_builtin_target_connectors_registered"
+    "test_every_connector_has_a_server_identity_decision"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Flaky due to comparison with magic object
