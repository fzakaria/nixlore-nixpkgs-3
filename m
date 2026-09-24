From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.gramps-gedcom7: init at 0.6.1
Date: Thu, 24 Sep 2026 10:48:22 +0000
Message-ID: <566475.patch.0070dd61d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <566475@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475/commits/0070dd61d8d2ba9d62cd0bd3814c468dd0023c19
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/DavidMStraub/gramps-gedcom7
---
 .../python-modules/gramps-gedcom7/default.nix | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/gramps-gedcom7/default.nix

diff --git a/pkgs/development/python-modules/gramps-gedcom7/default.nix b/pkgs/development/python-modules/gramps-gedcom7/default.nix
new file mode 100644
index 000000000000..a827977aad65
--- /dev/null
+++ b/pkgs/development/python-modules/gramps-gedcom7/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  click,
+  gedcom7,
+  gobject-introspection,
+  gramps,
+  gtk3,
+  pytestCheckHook,
+  setuptools-scm,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "gramps-gedcom7";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DavidMStraub";
+    repo = "gramps-gedcom7";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-e4gz7v/pBR3Rxa4pQfmuC4rmt3GG0avnckuS0nrKDcM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    click
+    gedcom7
+    gramps
+  ];
+
+  nativeCheckInputs = [
+    gobject-introspection
+    pytestCheckHook
+  ];
+
+  checkInputs = [ gtk3 ];
+
+  disabledTests = [
+    # Wrong MIME type detected for .1 file extension
+    "test_media_with_an_unknown_type_is_given_one_and_reported"
+  ];
+
+  pythonImportsCheck = [ "gramps_gedcom7" ];
+
+  meta = {
+    description = "GEDCOM 7 support for Gramps";
+    homepage = "https://github.com/DavidMStraub/gramps-gedcom7";
+    changelog = "https://github.com/DavidMStraub/gramps-gedcom7/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ anthonyroussel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c9860311a12f..0ca4e243abf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7436,6 +7436,8 @@ self: super: with self; {
 
   gramps = callPackage ../development/python-modules/gramps { };
 
+  gramps-gedcom7 = callPackage ../development/python-modules/gramps-gedcom7 { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   grandstream-home-api = callPackage ../development/python-modules/grandstream-home-api { };
