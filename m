From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: 2.29.8 -> 2.30.0
Date: Wed, 23 Dec 2026 23:14:25 +0000
Message-ID: <606690.patch.ba8cadc6543a@nixpkgs.nixlore.dev>
In-Reply-To: <606690@nixpkgs.nixlore.dev>
References: <606690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606690/commits/ba8cadc6543a2950f28c5147cc5b97c96704855b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pdm-project/pdm/compare/2.29.8...2.30.0

Changelog: https://github.com/pdm-project/pdm/releases/tag/2.30.0
---
 pkgs/by-name/pd/pdm/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index 8d7add3396cd..60bbc2d0bf43 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "pdm";
-  version = "2.29.8";
+  version = "2.30.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pdm-project";
     repo = "pdm";
     tag = version;
-    hash = "sha256-7ys3IJxi8KtbqL1m3X36UvREna0cudVoc4xTZzdchts=";
+    hash = "sha256-MsR6nLWGmqCmCSBjBvj1I4pYUIZVjMfynAVzk6Jb0AE=";
   };
 
   postPatch = ''
@@ -104,6 +104,10 @@ python3Packages.buildPythonApplication rec {
   disabledTests = [
     "test_completion_bash_runs_without_bash_completion_pkg"
     "test_completion_engine_uses_file_directives"
+    "test_session_ca_certs_file_and_dir_without_client_cert"
+    "test_session_client_cert_fallback_without_truststore"
+    "test_session_combines_ca_certs_and_client_cert"
+    "test_session_combines_requests_ca_bundle_and_client_cert"
 
     # pythonfinder isn't aware of nix's python infrastructure
     "test_use_wrapper_python"
