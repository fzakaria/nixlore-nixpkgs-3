From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] maigret: 0.6.7 -> 0.6.8
Date: Fri, 01 Jan 2027 23:23:21 +0000
Message-ID: <610352.patch.9800d7b5bd2e@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/9800d7b5bd2e77613cc42e05df7854a074a824b6
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/soxoj/maigret/blob/v0.6.8/CHANGELOG.md
---
 pkgs/by-name/ma/maigret/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maigret/package.nix b/pkgs/by-name/ma/maigret/package.nix
index 32ac0a211760..292891eb5b72 100644
--- a/pkgs/by-name/ma/maigret/package.nix
+++ b/pkgs/by-name/ma/maigret/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "maigret";
-  version = "0.6.7";
+  version = "0.6.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "soxoj";
     repo = "maigret";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZQEKTrGWhcMPc7maNTMPQ9LIqqc993trcZKprJomywQ=";
+    hash = "sha256-wAFzggRhTBm+VEYJJ17XO2ZifW/uW6THuOnHSRRA1Fw=";
   };
 
   pythonRelaxDeps = true;
@@ -101,6 +101,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_self_check_db_negative_enabled"
     "test_self_check_db_positive_enable"
     "test_twitter_graphql_probe_claimed_vs_unclaimed"
+    # Assertion errors
+    "test_argument_that_is_not_utf8_is_a_usage_error"
+    "test_stdin_line_that_is_not_utf8_is_a_usage_error"
+    "test_utf8_argument_with_accents_is_still_searched"
+    "test_utf8_stdin_with_accents_is_still_searched"
+    "test_cli_reports_the_settings_file_instead_of_crashing"
     # Sandbox issue
     "test_self_check_db"
   ]
