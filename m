From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! python3Packages.wapiti-swagger: 0.2.0 -> 0.3.1
Date: Mon, 28 Dec 2026 23:14:12 +0000
Message-ID: <608712.patch.d97d71715739@nixpkgs.nixlore.dev>
In-Reply-To: <608712@nixpkgs.nixlore.dev>
References: <608712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608712/commits/d97d717157396a6a5405b789570c06f3f712c09a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wapiti/package.nix | 169 ++++++++++++++---------------
 1 file changed, 84 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index d47fecfca43d..ccb6d969ca4c 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -2,15 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   nix-update-script,
   php,
+  sslscan,
   python3Packages,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "wapiti";
+  pname = "wapiti3";
   version = "3.3.8";
   pyproject = true;
 
@@ -21,10 +23,59 @@ python3Packages.buildPythonApplication (finalAttrs: {
     hash = "sha256-H3SqWMdx4e2/5t1yosaVVq7zB2quA+LnWw1ol9mRV1A=";
   };
 
-  pythonRelaxDeps = true;
-
-  # The distribution is named wapiti3 upstream, but the package and command are named wapiti.
-  dontCheckPythonMetadata = true;
+  # Backport Swagger 0.3.x support from upstream master.
+  patches = [
+    # fix(swagger): send array items of header parameters as text
+    (fetchpatch {
+      name = "swagger-array-items.patch";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/2fb76aa8d69a45e42f6d9190aa2ec0a410274138.patch";
+      includes = [
+        "wapitiCore/parsers/swagger.py"
+        "tests/parsers/test_swagger_parser.py"
+      ];
+      hash = "sha256-PC8KNBLKt/iCXpEK8Zt1WGErNhb3wRJkeE5U4LXaXOA=";
+    })
+    # fix(swagger): send multipart/form-data bodies as such
+    (fetchpatch {
+      name = "swagger-multipart.patch";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/3efaf50f5d79c0754add5fb086671785477be1f8.patch";
+      includes = [
+        "pyproject.toml"
+        "wapitiCore/parsers/swagger.py"
+        "tests/parsers/test_swagger_parser.py"
+        "tests/parsers/test_swagger_parser_enctype.py"
+      ];
+      hash = "sha256-foxAgjiuQouIqsGHEdNJZ7/SACeAtSR9shrmAmOzx/0=";
+    })
+    # fix(swagger): require wapiti-swagger 0.3.1
+    (fetchpatch {
+      name = "swagger-require-0.3.1.patch";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/d02e2769909b3cf089c2fbb6dbf4a7931626a92a.patch";
+      includes = [ "pyproject.toml" ];
+      hash = "sha256-vwW+IBYloKckJbZeCDu9J+wjrfRMKV+CHaJtbp1Yps4=";
+    })
+    # fix(swagger): send an accepted value for enum and const parameters
+    (fetchpatch {
+      name = "swagger-accepted-values.patch";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/00d2f947accfee3aea1ee44176a2f30cc3fe7408.patch";
+      includes = [
+        "wapitiCore/parsers/swagger.py"
+        "tests/parsers/test_swagger_parser.py"
+      ];
+      hash = "sha256-4U2Bod+swuoxyPCiItExYqc3jY00KuuJIFllXVhonEU=";
+    })
+    # fix(swagger): accept non-ASCII values in header parameters
+    (fetchpatch {
+      name = "swagger-non-ascii-headers.patch";
+      url = "https://github.com/wapiti-scanner/wapiti/commit/b637fd695b1418a07cd02dae0a59b0b6ac28b3d1.patch";
+      includes = [
+        "wapitiCore/parsers/swagger.py"
+        "tests/parsers/test_swagger_parser.py"
+        "tests/web/test_request_target.py"
+      ];
+      hash = "sha256-t6TPyhmjNMDIyhdKCd9L7K9xOsJWMgEQlF0l7xA4DtQ=";
+    })
+  ];
 
   build-system = with python3Packages; [ setuptools ];
 
@@ -50,6 +101,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ sslscan ])
+  ];
+
   nativeCheckInputs =
     with python3Packages;
     [
@@ -60,6 +118,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ]
     ++ [
       php
+      sslscan
       writableTmpDirAsHomeHook
     ];
 
@@ -69,89 +128,29 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   doInstallCheck = true;
 
-  disabledTests = [
-    # Tests requires network access
-    "test_attr"
-    "test_bad_separator_used"
-    "test_blind"
-    "test_chunked_timeout"
-    "test_cookies_detection"
-    "test_cookies"
-    "test_csrf_cases"
-    "test_detection"
-    "test_direct"
-    "test_dom_detection"
-    "test_drop_cookies"
-    "test_escape_with_style"
-    "test_explorer_extract_links"
-    "test_explorer_filtering"
-    "test_explorer_for_non_existing_files"
-    "test_false"
-    "test_fetch_source_files_typo3"
-    "test_fetch_source_files"
-    "test_frame"
-    "test_headers_detection"
-    "test_html_detection"
-    "test_implies_detection"
-    "test_inclusion_detection"
-    "test_magento_multi_version_detected"
-    "test_magento_version_detected"
-    "test_merge_with_and_without_redirection"
-    "test_meta_detection"
-    "test_multi_detection"
-    "test_no_crash"
-    "test_ns_takeover"
-    "test_options"
-    "test_out_of_band"
-    "test_partial_tag_name_escape"
-    "test_prefix_and_suffix_detection"
-    "test_qs_limit"
-    "test_rare_tag_and_event"
-    "test_redirect_detection"
-    "test_request_object"
-    "test_save_and_restore_state"
-    "test_script"
-    "test_ssrf"
-    "test_swagger_parser"
-    "test_tag_name_escape"
-    "test_timeout"
-    "test_title_false_positive"
-    "test_title_positive"
-    "test_true_positive_request_count"
-    "test_unregistered_cname"
-    "test_url_detection"
-    "test_verify_dns"
-    "test_vulnerabilities"
-    "test_warning"
-    "test_whole"
-    "test_xss_inside_tag_input"
-    "test_xss_inside_tag_link"
-    "test_xss_uppercase_no_script"
-    "test_xss_with_strong_csp"
-    "test_xss_with_weak_csp"
-    "test_xxe"
-    # Requires a PHP installation
-    "test_cookies"
-    "test_fallback_to_html_injection"
-    "test_loknop_lfi_to_rce"
-    "test_open_redirect"
-    "test_redirect"
-    "test_timesql"
-    "test_xss_inside_href_link"
-    "test_xss_inside_src_iframe"
-    # TypeError: Expected bytes or bytes-like object got: <class 'str'>
-    "test_persister_upload"
-    # Requires creating a socket to an external URL
-    "test_attack_unifi"
-    # AssertionError
-    "test_comment_in_noscript_context"
-    "test_noscript_context"
-    "test_title_context"
+  disabledTestMarks = [
+    # Download external databases
+    "internet"
   ];
 
   disabledTestPaths = [
-    # Requires sslyze which is obsolete and was removed
-    "tests/attack/test_mod_ssl.py"
+    # Require a Playwright browser
+    "tests/attack/test_mod_cms.py::test_fetch_source_files"
+    "tests/attack/test_mod_cms.py::test_fetch_source_files_typo3"
+    "tests/attack/test_mod_cms.py::test_magento_multi_version_detected"
+    "tests/attack/test_mod_cms.py::test_magento_version_detected"
+    "tests/web/test_headless_click.py"
+    "tests/web/test_headless_forms.py"
+
+    # Require DNS resolution
+    "tests/attack/test_mod_log4shell.py::test_attack_unifi"
+    "tests/attack/test_mod_log4shell.py::test_verify_dns"
+    "tests/attack/test_mod_takeover.py::test_ns_takeover"
+    "tests/attack/test_mod_takeover.py::test_unregistered_cname"
+
+    # Assertion failures with the current PHP version
+    "tests/attack/test_mod_file.py::test_loknop_lfi_to_rce"
+    "tests/attack/test_mod_xxe.py::test_direct_param"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # PermissionError: [Errno 13] Permission denied: '/tmp/crawl.db'
