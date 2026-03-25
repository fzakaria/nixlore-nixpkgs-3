From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.django-modern-rest: 0.17.0 -> 0.18.0
Date: Wed, 25 Mar 2026 11:51:16 +0000
Message-ID: <503348.patch.3cda109b7eef@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/3cda109b7eef6b08f0c9399886289922059267db
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wemake-services/django-modern-rest/releases/tag/0.18.0
Assisted-by: Codex (OpenAI GPT-6)
---
 .../django-modern-rest/default.nix            | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/django-modern-rest/default.nix b/pkgs/development/python-modules/django-modern-rest/default.nix
index 7f65418e6895..5b1ba4d9f1ac 100644
--- a/pkgs/development/python-modules/django-modern-rest/default.nix
+++ b/pkgs/development/python-modules/django-modern-rest/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
   python,
   pythonOlder,
   runCommand,
@@ -49,7 +48,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "django-modern-rest";
-  version = "0.17.0";
+  version = "0.18.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -58,18 +57,9 @@ buildPythonPackage (finalAttrs: {
     owner = "wemake-services";
     repo = "django-modern-rest";
     tag = finalAttrs.version;
-    hash = "sha256-7FaD9gvWE4OWaJq8m8DIVk6I49a6jDjoF5CUjRCyZdA=";
+    hash = "sha256-aYxx7H/ubxPF3KhyhMbGpB7fKCoOEQa5rZq1q+SZNSg=";
   };
 
-  patches = lib.optionals (lib.versionAtLeast django-allauth.version "65.22") [
-    (fetchpatch {
-      name = "django-allauth-65.22-compat.patch";
-      url = "https://github.com/wemake-services/django-modern-rest/commit/be0395cc59697e10eaebea2d1892ea72a34c3b96.patch?full_index=1";
-      includes = [ "dmr/security/allauth/auth.py" ];
-      hash = "sha256-GzZMdmjVIM3kwjqIDeQvnggvDjYuirFzrRgwuzn715k=";
-    })
-  ];
-
   postPatch = ''
     # xmltodict-rs is not packaged in nixpkgs; xmltodict is API-compatible
     # for the parse/unparse calls used here.
@@ -158,6 +148,13 @@ buildPythonPackage (finalAttrs: {
     # error message for invalid XML differs between xmltodict (expat) and
     # xmltodict-rs ("unclosed token" vs "unclosed element(s) found")
     "test_negotiation_invalid_xml"
+  ]
+  # Older msgspec versions report a different UTF-8 decoding error.
+  ++ lib.optional (lib.versionOlder msgspec.version "0.23") "test_msgpack_invalid_utf8"
+  # Older Polyfactory versions generate values even when a field has an explicit example.
+  ++ lib.optionals (lib.versionOlder polyfactory.version "3.5") [
+    "test_date_examples_do_not_depend_on_now"
+    "test_field_examples_used_model_example"
   ];
 
   pythonImportsCheck = [ "dmr" ];
