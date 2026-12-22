From: "Kevin Deldycke" <kevin@deldycke.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] meta-package-manager: 8.3.1 -> 8.4.0
Date: Tue, 22 Dec 2026 17:28:59 +0000
Message-ID: <606043.patch.4b668e414d3a@nixpkgs.nixlore.dev>
In-Reply-To: <606043@nixpkgs.nixlore.dev>
References: <606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606043/commits/4b668e414d3a03a88f2d9a05c35dd45ae0ce7626
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kdeldycke/meta-package-manager/releases/tag/v8.4.0
---
 pkgs/by-name/me/meta-package-manager/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/me/meta-package-manager/package.nix b/pkgs/by-name/me/meta-package-manager/package.nix
index 26a450ac487e..2fc6b71a232e 100644
--- a/pkgs/by-name/me/meta-package-manager/package.nix
+++ b/pkgs/by-name/me/meta-package-manager/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "meta-package-manager";
-  version = "8.3.1";
+  version = "8.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kdeldycke";
     repo = "meta-package-manager";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tIRTAE6CbuXKpH19FkvFnpm4b+UG2RBn+H861kbq5zo=";
+    hash = "sha256-jNqsaQU92AE6XZ1ixxFcIagekY8fTPsCUsvWDYKK3g8=";
   };
 
   build-system = with python3Packages; [ uv-build ];
@@ -22,6 +22,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     click-extra
     extra-platforms
     tomli-w
+    tomlrt
   ];
 
   nativeCheckInputs = with python3Packages; [
@@ -30,10 +31,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     # marker check of 8.3.0 refuses to collect unregistered. Its setup hook
     # also spreads the suite over every build core.
     pytest-xdist
-    # tests/test_docs.py parses the GitHub workflow YAML files and loads
-    # docs/docs_update.py, which round-trips pyproject.toml with tomlrt.
+    # tests/test_docs.py parses the GitHub workflow YAML files.
     pyyaml
-    tomlrt
     # The SBOM unit tests import the `[sbom-offline]` and `[sbom-online]`
     # extras: the CycloneDX renderer and its JSON/XML schema validators, the
     # purl and SPDX writers, and the mocked HTTP client of the OSV adapter.
