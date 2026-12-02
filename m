From: "flouffy0" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.ovld: init at 0.5.18
Date: Wed, 02 Dec 2026 21:09:49 +0000
Message-ID: <596806.patch.781d5173c8c3@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/781d5173c8c326c15c63c88ade086b92df0a3ff5
X-GitHub-Login: flouffy0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/ovld/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovld/default.nix

diff --git a/pkgs/development/python-modules/ovld/default.nix b/pkgs/development/python-modules/ovld/default.nix
new file mode 100644
index 000000000000..44c8ed599167
--- /dev/null
+++ b/pkgs/development/python-modules/ovld/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+  pytest-benchmark,
+  pytest-regressions,
+  codefind,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ovld";
+  version = "0.5.18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "breuleux";
+    repo = "ovld";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Y84Azx19NNnBSoW4A+B9hsvN0Rs6+5vMebPi1Pdf8e4=";
+  };
+
+  build-system = [ hatchling ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-benchmark
+    pytest-regressions
+    codefind
+  ];
+
+  pythonImportsCheck = [ "ovld" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Overloading Python functions";
+    homepage = "https://ovld.readthedocs.io/en/latest/";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.flouffy0 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b1b472c9ae8..e952b4273abc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13411,6 +13411,8 @@ self: super: with self; {
 
   ovh = callPackage ../development/python-modules/ovh { };
 
+  ovld = callPackage ../development/python-modules/ovld { };
+
   ovmfvartool = callPackage ../development/python-modules/ovmfvartool { };
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
