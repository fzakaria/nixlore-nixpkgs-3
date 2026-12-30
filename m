From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-structlog: 10.1.0 -> 11.0.0
Date: Wed, 30 Dec 2026 09:17:27 +0000
Message-ID: <609350.patch.6e155a972f73@nixpkgs.nixlore.dev>
In-Reply-To: <609350@nixpkgs.nixlore.dev>
References: <609350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609350/commits/6e155a972f73f9b0eb54e36afbe7fca09eebe94f
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jrobichaud/django-structlog/blob/11.0.0/docs/changelog.rst

The demo project now requires Django 6.0 (django.tasks), so run the
test_app suite with config.settings.test like upstream's tox
configuration does. pytest-env provides the environment variables the
settings read.
---
 .../python-modules/django-structlog/default.nix       | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-structlog/default.nix b/pkgs/development/python-modules/django-structlog/default.nix
index 39d4ea4398a5..8b5cde32fc1d 100644
--- a/pkgs/development/python-modules/django-structlog/default.nix
+++ b/pkgs/development/python-modules/django-structlog/default.nix
@@ -18,20 +18,21 @@
   factory-boy,
   pytest-asyncio,
   pytest-django,
+  pytest-env,
   pytest-mock,
   redisTestHook,
   pytestCheckHook,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "django-structlog";
-  version = "10.1.0";
+  version = "11.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jrobichaud";
     repo = "django-structlog";
     tag = finalAttrs.version;
-    hash = "sha256-HQxvkArh0WPbVoIoiiSlb2YRk+cJvow/dE/O2JjMlIQ=";
+    hash = "sha256-8shICYmgl1u0dHNjK09QMxuwCJiS1zBKbcQtRB73gdw=";
   };
 
   build-system = [ setuptools ];
@@ -48,11 +49,12 @@ buildPythonPackage (finalAttrs: {
     commands = [ django-extensions ];
   };
 
+  # Same invocation as upstream's tox configuration; the demo project requires Django 6.0
   preCheck = ''
-    export DJANGO_SETTINGS_MODULE=config.settings.test_demo_app
+    export DJANGO_SETTINGS_MODULE=config.settings.test
   '';
 
-  enabledTestPaths = [ "django_structlog_demo_project" ];
+  enabledTestPaths = [ "test_app" ];
 
   pythonImportsCheck = [
     "django_structlog"
@@ -63,6 +65,7 @@ buildPythonPackage (finalAttrs: {
     factory-boy
     pytest-asyncio
     pytest-django
+    pytest-env
     pytest-mock
     pytestCheckHook
     django-allauth
