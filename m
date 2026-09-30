From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/23] python3Packages.chardet_7: init at 7.7.0
Date: Wed, 30 Sep 2026 16:36:37 +0000
Message-ID: <568727.patch.b16ee6a0ad0d@nixpkgs.nixlore.dev>
In-Reply-To: <568727@nixpkgs.nixlore.dev>
References: <568727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568727/commits/b16ee6a0ad0db816d16464f7af3e4d9644b82c3d
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260930163637.DAxrnrtKCwqpGThIMR3Ux6FxYb7oZxwX2rsGmRYQCGQ@z>

---
 pkgs/development/python-modules/chardet/7.nix | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/chardet/7.nix

diff --git a/pkgs/development/python-modules/chardet/7.nix b/pkgs/development/python-modules/chardet/7.nix
new file mode 100644
index 000000000000..b3dff7f49f5d
--- /dev/null
+++ b/pkgs/development/python-modules/chardet/7.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "chardet";
+  version = "7.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "chardet";
+    repo = "chardet";
+    tag = finalAttrs.version;
+    hash = "sha256-AwyQ5+vNMINdkJBHHq8dBa4br3TA4hpYMK9E82zrC6U=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    ln -s ${
+      fetchFromGitHub {
+        name = "chardet-test-data-${finalAttrs.version}";
+        owner = "chardet";
+        repo = "test-data";
+        tag = finalAttrs.version;
+        hash = "sha256-JZjRfUb+8a1crXbCxmcT2ZzWvNt+Ln6fM0c18kUrDsY=";
+      }
+    } tests/data
+  '';
+
+  pythonImportsCheck = [ "chardet" ];
+
+  meta = {
+    changelog = "https://github.com/chardet/chardet/releases/tag/${finalAttrs.src.tag}";
+    description = "Universal encoding detector";
+    mainProgram = "chardetect";
+    homepage = "https://github.com/chardet/chardet";
+    license = lib.licenses.bsd0;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26bf407a4711..8c3cc1f4e487 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3158,6 +3158,8 @@ self: super: with self; {
 
   chardet_5 = callPackage ../development/python-modules/chardet/5.nix { };
 
+  chardet_7 = callPackage ../development/python-modules/chardet/7.nix { };
+
   charset-normalizer = callPackage ../development/python-modules/charset-normalizer { };
 
   chat-downloader = callPackage ../development/python-modules/chat-downloader { };
