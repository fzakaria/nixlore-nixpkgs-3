From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.django-amenities: init at 0-unstable-2025-09-17
Date: Wed, 23 Dec 2026 14:35:41 +0000
Message-ID: <606442.patch.1d23dbd36845@nixpkgs.nixlore.dev>
In-Reply-To: <606442@nixpkgs.nixlore.dev>
References: <606442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606442/commits/1d23dbd36845e0d822a0375a9641b0736754d02b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143541.xpzrNY3KnoS_kl1uYLeBxO23mVJ6dOlo5Z-W82Sa1pQ@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../django-amenities/default.nix              | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-amenities/default.nix

diff --git a/pkgs/development/python-modules/django-amenities/default.nix b/pkgs/development/python-modules/django-amenities/default.nix
new file mode 100644
index 000000000000..7165cb12b30c
--- /dev/null
+++ b/pkgs/development/python-modules/django-amenities/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  django,
+  pythonOlder,
+  setuptools,
+  fetchFromGitHub,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  pname = "django-amenities";
+  version = "0-unstable-2025-09-17";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "okfde";
+    repo = "django-amenities";
+    # No tagged release yet
+    rev = "0b2a1298f3f6d121d2c9d628587a74d9d9f9d57f";
+    hash = "sha256-GsHfFAbfJ84JG6ROGx9QOccAjBrEFpebPKFNcfR4D9w=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    lxml
+  ];
+
+  pythonImportsCheck = [ "django_amenities" ];
+
+  meta = {
+    description = "Django App to import and store OpenStreetMap nodes";
+    homepage = "https://github.com/okfde/django-amenities";
+    changelog = "https://github.com/okfde/django-amenities/blob/${src.rev}/CHANGELOG";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba9e735d9d28..dc3f5ae76344 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4685,6 +4685,8 @@ self: super: with self; {
 
   django-annoying = callPackage ../development/python-modules/django-annoying { };
 
+  django-amenities = callPackage ../development/python-modules/django-amenities { };
+
   django-anymail = callPackage ../development/python-modules/django-anymail { };
 
   django-app-helper = callPackage ../development/python-modules/django-app-helper { };
