From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.django-countries: drop graphene-django dependency
Date: Sat, 12 Dec 2026 15:20:02 +0000
Message-ID: <601400.patch.c70d0edcefd8@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/c70d0edcefd8b3ef9cd11f7622beb919d6f91b6e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152002.v5Sq_XAqOO2q9JeWROSvwwestXE6JbBoMkmmEHjtcGs@z>

It's dead, Jim.
---
 .../python-modules/django-countries/default.nix            | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-countries/default.nix b/pkgs/development/python-modules/django-countries/default.nix
index 19d133db267f..9116a4f47d7b 100644
--- a/pkgs/development/python-modules/django-countries/default.nix
+++ b/pkgs/development/python-modules/django-countries/default.nix
@@ -13,7 +13,6 @@
   # tests
   django,
   djangorestframework,
-  graphene-django,
   pytestCheckHook,
   pytest-django,
 }:
@@ -45,7 +44,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     django
     djangorestframework
-    graphene-django
     pytestCheckHook
     pytest-django
   ];
@@ -55,6 +53,11 @@ buildPythonPackage rec {
     "test_iter_caching"
   ];
 
+  disabledTestPaths = [
+    # uses graphene, which is very dead
+    "django_countries/tests/graphql"
+  ];
+
   meta = {
     description = "Provides a country field for Django models";
     longDescription = ''
