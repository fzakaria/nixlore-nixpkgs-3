From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-permissionedforms: rename from permissionedforms
Date: Wed, 30 Dec 2026 09:32:22 +0000
Message-ID: <609358.patch.b9be43c31498@nixpkgs.nixlore.dev>
In-Reply-To: <609358@nixpkgs.nixlore.dev>
References: <609358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609358/commits/b9be43c31498e1bbbaacf83038bbc15ef93dc2bf
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-permissionedforms/default.nix      | 39 +++++++++++++++++++
 .../permissionedforms/default.nix             | 39 -------------------
 .../python-modules/wagtail/default.nix        |  4 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 44 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/python-modules/django-permissionedforms/default.nix
 delete mode 100644 pkgs/development/python-modules/permissionedforms/default.nix

diff --git a/pkgs/development/python-modules/django-permissionedforms/default.nix b/pkgs/development/python-modules/django-permissionedforms/default.nix
new file mode 100644
index 000000000000..138ad363d263
--- /dev/null
+++ b/pkgs/development/python-modules/django-permissionedforms/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  django,
+  django-modelcluster,
+  fetchFromGitHub,
+  lib,
+  python,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-permissionedforms";
+  version = "0.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    repo = "django-permissionedforms";
+    owner = "wagtail";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DQzPGmh5UEVpGWnW3IrEVPkZZ8mdiW9J851Ej4agTDc=";
+  };
+
+  propagatedBuildInputs = [ django ];
+
+  checkInputs = [ django-modelcluster ];
+
+  checkPhase = ''
+    ${python.interpreter} runtests.py
+  '';
+
+  pythonImportsCheck = [ "permissionedforms" ];
+
+  meta = {
+    description = "Django extension for creating forms that vary according to user permissions";
+    homepage = "https://github.com/wagtail/django-permissionedforms";
+    changelog = "https://github.com/wagtail/django-permissionedforms/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ sephi ];
+  };
+})
diff --git a/pkgs/development/python-modules/permissionedforms/default.nix b/pkgs/development/python-modules/permissionedforms/default.nix
deleted file mode 100644
index 8b3dfb6cd9d1..000000000000
--- a/pkgs/development/python-modules/permissionedforms/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  buildPythonPackage,
-  django,
-  django-modelcluster,
-  fetchFromGitHub,
-  lib,
-  python,
-}:
-
-buildPythonPackage rec {
-  pname = "permissionedforms";
-  version = "0.1";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    repo = "django-permissionedforms";
-    owner = "wagtail";
-    rev = "v${version}";
-    hash = "sha256-DQzPGmh5UEVpGWnW3IrEVPkZZ8mdiW9J851Ej4agTDc=";
-  };
-
-  propagatedBuildInputs = [ django ];
-
-  checkInputs = [ django-modelcluster ];
-
-  checkPhase = ''
-    ${python.interpreter} runtests.py
-  '';
-
-  pythonImportsCheck = [ "permissionedforms" ];
-
-  meta = {
-    description = "Django extension for creating forms that vary according to user permissions";
-    homepage = "https://github.com/wagtail/django-permissionedforms";
-    changelog = "https://github.com/wagtail/django-permissionedforms/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ sephi ];
-  };
-}
diff --git a/pkgs/development/python-modules/wagtail/default.nix b/pkgs/development/python-modules/wagtail/default.nix
index bcc06526836f..537afd856f01 100644
--- a/pkgs/development/python-modules/wagtail/default.nix
+++ b/pkgs/development/python-modules/wagtail/default.nix
@@ -25,7 +25,7 @@
   laces,
   modelsearch,
   openpyxl,
-  permissionedforms,
+  django-permissionedforms,
   pillow,
   requests,
   telepath,
@@ -90,7 +90,7 @@ buildPythonPackage (finalAttrs: {
     laces
     modelsearch
     openpyxl
-    permissionedforms
+    django-permissionedforms
     pillow
     requests
     telepath
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 9b7bb66772fc..040901f37e49 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -555,6 +555,7 @@ mapAliases {
   pep257 = throw "'pep257' has been renamed to/replaced by 'pydocstyle'"; # Converted to throw 2025-10-29
   pep517 = throw "'pep517' has been renamed to pyproject-hooks (low-level) and build (high-level)"; # Added 2026-11-02
   percol = throw "percol has been removed because it hasn't been updated since 2019"; # added 2025-05-25
+  permissionedforms = warnAlias "'permissionedforms' has been renamed to 'django-permissionedforms'" django-permissionedforms; # Added 2026-12-30
   piano-transcription-inference = throw "'piano-transcription-inference' has been removed, because its upstream repo was archived in 2025."; # added 2026-08-13
   pilight = throw "'pilight' has been removed, because it is unmaintained since 2019 and the integration was removed from Home Assistant."; # added 2026-05-06
   pillow-avif-plugin = throw "'pillow-avif-plugin' has been removed because 'pillow' has native avif support since 11.3"; # added 2025-11-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cdc115489fe4..c9b42d27b1c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4925,6 +4925,8 @@ self: super: with self; {
 
   django-payments = callPackage ../development/python-modules/django-payments { };
 
+  django-permissionedforms = callPackage ../development/python-modules/django-permissionedforms { };
+
   django-pgactivity = callPackage ../development/python-modules/django-pgactivity { };
 
   django-pghistory = callPackage ../development/python-modules/django-pghistory { };
@@ -13817,8 +13819,6 @@ self: super: with self; {
 
   periodiq = callPackage ../development/python-modules/periodiq { };
 
-  permissionedforms = callPackage ../development/python-modules/permissionedforms { };
-
   perplexityai = callPackage ../development/python-modules/perplexityai { };
 
   persim = callPackage ../development/python-modules/persim { };
