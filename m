From: "Sergey Silaev" <hello@8am.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.django-modern-rest: adapt to staging dependencies
Date: Wed, 25 Mar 2026 11:51:14 +0000
Message-ID: <503348.patch.8b18f78cb795@nixpkgs.nixlore.dev>
In-Reply-To: <503348@nixpkgs.nixlore.dev>
References: <503348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503348/commits/8b18f78cb7958d71bbc61150fb5c01aad531c80c
X-GitHub-Login: sesav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260325115114.b51z1R5ypaSFaQgwSsInOajUEIGb2QNgkElbuS1SABw@z>

Assisted-by: Codex (OpenAI GPT-6.2 Astra)
---
 .../django-modern-rest/default.nix            | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-modern-rest/default.nix b/pkgs/development/python-modules/django-modern-rest/default.nix
index 3e36db5d34a1..7f65418e6895 100644
--- a/pkgs/development/python-modules/django-modern-rest/default.nix
+++ b/pkgs/development/python-modules/django-modern-rest/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   python,
   pythonOlder,
   runCommand,
@@ -60,6 +61,15 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-7FaD9gvWE4OWaJq8m8DIVk6I49a6jDjoF5CUjRCyZdA=";
   };
 
+  patches = lib.optionals (lib.versionAtLeast django-allauth.version "65.22") [
+    (fetchpatch {
+      name = "django-allauth-65.22-compat.patch";
+      url = "https://github.com/wemake-services/django-modern-rest/commit/be0395cc59697e10eaebea2d1892ea72a34c3b96.patch?full_index=1";
+      includes = [ "dmr/security/allauth/auth.py" ];
+      hash = "sha256-GzZMdmjVIM3kwjqIDeQvnggvDjYuirFzrRgwuzn715k=";
+    })
+  ];
+
   postPatch = ''
     # xmltodict-rs is not packaged in nixpkgs; xmltodict is API-compatible
     # for the parse/unparse calls used here.
@@ -67,13 +77,6 @@ buildPythonPackage (finalAttrs: {
       tests/infra/xml_format.py \
       django_test_app/server/apps/negotiations/views.py \
       --replace-fail "import xmltodict_rs as xmltodict" "import xmltodict"
-
-    # pydantic-extra-types 2.11.0 does not export Color at the package root.
-    substituteInPlace \
-      tests/test_unit/test_plugins/test_pydantic/test_complex_pydantic_fields.py \
-      tests/test_unit/test_plugins/test_pydantic/test_pydantic_dataclasses.py \
-      tests/test_unit/test_plugins/test_pydantic/test_pydantic_snapshots.py \
-      --replace-fail "from pydantic_extra_types import Color" "from pydantic_extra_types.color import Color"
   '';
 
   build-system = [
@@ -119,7 +122,6 @@ buildPythonPackage (finalAttrs: {
     faker
     freezegun
     inline-snapshot
-    orjson
     phonenumbers
     punq
     pytestCheckHook
@@ -132,6 +134,7 @@ buildPythonPackage (finalAttrs: {
     syrupy
     xmltodict
   ]
+  ++ lib.optional (python.implementation == "cpython" && pythonOlder "3.14") orjson
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   enabledTestPaths = [ "tests" ];
