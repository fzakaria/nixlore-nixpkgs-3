From: "Daniel Schaefer" <git@danielschaefer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paperless: Use pytest 4 derivation directly
Date: Sat, 14 Sep 2019 17:17:00 +0000
Message-ID: <68807.patch.7235836174ed@nixpkgs.nixlore.dev>
In-Reply-To: <68807@nixpkgs.nixlore.dev>
References: <68807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68807/commits/7235836174ed5ee1cc058d4599b36dc2fbc5f35d
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot have pytest_4 as a toplevel attribute because having multiple
versions on the PYTHONPATH isn't possible. Therefore we have to call it
directly here.
---
 pkgs/applications/office/paperless/default.nix                | 4 +++-
 .../office/paperless/python-modules/django-crispy-forms.nix   | 4 ++--
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
index 97088f360417..333ce8aac3dc 100644
--- a/pkgs/applications/office/paperless/default.nix
+++ b/pkgs/applications/office/paperless/default.nix
@@ -112,7 +112,9 @@ let
       pyocr = pyocrWithUserTesseract super;
       # These are pre-release versions, hence they are private to this pkg
       django-filter = self.callPackage ./python-modules/django-filter.nix {};
-      django-crispy-forms = self.callPackage ./python-modules/django-crispy-forms.nix {};
+      django-crispy-forms = self.callPackage ./python-modules/django-crispy-forms.nix {
+        pytest = self.callPackage ../../../development/python-modules/pytest/4.nix {};
+      };
     };
   };
 
diff --git a/pkgs/applications/office/paperless/python-modules/django-crispy-forms.nix b/pkgs/applications/office/paperless/python-modules/django-crispy-forms.nix
index 465da3862471..c1e0f7da30f6 100644
--- a/pkgs/applications/office/paperless/python-modules/django-crispy-forms.nix
+++ b/pkgs/applications/office/paperless/python-modules/django-crispy-forms.nix
@@ -1,5 +1,5 @@
 { lib, buildPythonPackage, fetchFromGitHub
-, pytest_4, pytest-django, django }:
+, pytest, pytest-django, django }:
 
 buildPythonPackage {
   pname = "django-crispy-forms";
@@ -19,7 +19,7 @@ buildPythonPackage {
     export sourceRoot=source-
   '';
 
-  checkInputs = [ pytest_4 pytest-django django ];
+  checkInputs = [ pytest pytest-django django ];
 
   checkPhase = ''
     PYTHONPATH="$(pwd):$PYTHONPATH" \
