From: "fluffy-den" <louisquentin.pa.noe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.ovld: init at 0.5.18
Date: Wed, 02 Dec 2026 21:09:49 +0000
Message-ID: <596806.patch.ab7f8909d83d@nixpkgs.nixlore.dev>
In-Reply-To: <596806@nixpkgs.nixlore.dev>
References: <596806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596806/commits/ab7f8909d83d34e69ba126b0af8ff553ffd8e43e
X-GitHub-Login: fluffy-den
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202210949.JXubmCAMa5w6rS0KEeM7bf7GXaE-sn1txIeMvGvkifQ@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1017)
---
 .../python-modules/ovld/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/ovld/default.nix

diff --git a/pkgs/development/python-modules/ovld/default.nix b/pkgs/development/python-modules/ovld/default.nix
new file mode 100644
index 000000000000..85df0984d0f3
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
+    maintainers = [ lib.maintainers.fluffy-den ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d2c3a534a1ad..2935cd87af9a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13307,6 +13307,8 @@ self: super: with self; {
 
   ovh = callPackage ../development/python-modules/ovh { };
 
+  ovld = callPackage ../development/python-modules/ovld { };
+
   ovmfvartool = callPackage ../development/python-modules/ovmfvartool { };
 
   ovoenergy = callPackage ../development/python-modules/ovoenergy { };
