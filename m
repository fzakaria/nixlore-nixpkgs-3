From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qertain: init at 0.2.0
Date: Thu, 24 Dec 2026 22:04:23 +0000
Message-ID: <607063.patch.456659530a4a@nixpkgs.nixlore.dev>
In-Reply-To: <607063@nixpkgs.nixlore.dev>
References: <607063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607063/commits/456659530a4ad6f2114c3d7133e3fa3c71a97616
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tool to check whether a TLS endpoint uses post-quantum key exchange

https://github.com/kbpranay/qertain
---
 pkgs/by-name/qe/qertain/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/qe/qertain/package.nix

diff --git a/pkgs/by-name/qe/qertain/package.nix b/pkgs/by-name/qe/qertain/package.nix
new file mode 100644
index 000000000000..ed53c52d1edd
--- /dev/null
+++ b/pkgs/by-name/qe/qertain/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "qertain";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kbpranay";
+    repo = "qertain";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-omBwwxaasAZt9hv/h9e3asYMoKq8e5E+F6sFcgXM+2I=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  optional-dependencies = with python3Packages; {
+    mcp = [ mcp ];
+  };
+
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+    ]
+    ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [ "qertain" ];
+
+  doInstallCheck = true;
+
+  disabledTests = [
+    # Test requires network access
+    "test_mcp_tools_are_registered"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Tool to check whether a TLS endpoint uses post-quantum key exchange";
+    homepage = "https://github.com/kbpranay/qertain";
+    changelog = "https://github.com/kbpranay/qertain/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "qertain";
+  };
+})
