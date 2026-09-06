From: "Joseph Fox-Rabinovitz" <joseph.fox-rabinovitz@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mcap-protobuf-support: init at 0.6.0
Date: Sun, 06 Sep 2026 00:15:58 +0000
Message-ID: <560364.patch.f6c8d82b8540@nixpkgs.nixlore.dev>
In-Reply-To: <560364@nixpkgs.nixlore.dev>
References: <560364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560364/commits/f6c8d82b854015691c12bacf060e5f82cf018c6a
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
index 000000000000..d57f4ee30a24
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
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "foxglove";
+    repo = "mcap";
+    tag = "releases/python/mcap-protobuf-support/v${finalAttrs.version}";
+    hash = "sha256-D1WnOa0eMZB+oX+Zj/kICPcPLHMoxWj6kxODYgCaE+A=";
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
index 68e4264de3b6..d36806df26dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10879,6 +10879,8 @@ self: super: with self; {
 
   mcap = callPackage ../development/python-modules/mcap { };
 
+  mcap-protobuf-support = callPackage ../development/python-modules/mcap-protobuf-support { };
+
   mccabe = callPackage ../development/python-modules/mccabe { };
 
   mcdreforged = callPackage ../development/python-modules/mcdreforged { };
