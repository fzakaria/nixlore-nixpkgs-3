From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mcap-protobuf-support: init at 0.5.4
Date: Sun, 06 Sep 2026 00:15:58 +0000
Message-ID: <560364.patch.777f6cb5ad1c@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364/commits/777f6cb5ad1c4f7ee816768e2e5ab0e1499b0a8f
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mcap-protobuf-support/default.nix         | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/mcap-protobuf-support/default.nix

diff --git a/pkgs/development/python-modules/mcap-protobuf-support/default.nix b/pkgs/development/python-modules/mcap-protobuf-support/default.nix
new file mode 100644
index 000000000000..7e323fb45a7c
--- /dev/null
+++ b/pkgs/development/python-modules/mcap-protobuf-support/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  mcap,
+  protobuf,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mcap-protobuf-support";
+  version = "0.5.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap-protobuf-support/v${finalAttrs.version}";
+    hash = "sha256-BBS1M9LDBas7B0h9GB/r4fBrRcF1WAcXhWlX1J9+wmA=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/python/mcap-protobuf-support";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    mcap
+    protobuf
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "mcap_protobuf" ];
+
+  meta = {
+    description = "Protobuf support for the Python MCAP library";
+    homepage = "https://github.com/foxglove/mcap";
+    changelog = "https://github.com/foxglove/mcap/releases/tag/releases%2Fpython%2Fmcap-protobuf-support%2Fv${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jfr ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5db634849693..3ac1c9250f5e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10877,6 +10877,8 @@ self: super: with self; {
 
   mcap = callPackage ../development/python-modules/mcap { };
 
+  mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
