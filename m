From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] y4: init at 0.2.1
Date: Wed, 12 Aug 2026 14:38:32 +0000
Message-ID: <551905.patch.32a7f2530d96@nixpkgs.nixlore.dev>
In-Reply-To: <551905@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905/commits/32a7f2530d96f554d2efd473b99469bbc6a01ce0
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/y4/y4/package.nix | 40 ++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/y4/y4/package.nix

diff --git a/pkgs/by-name/y4/y4/package.nix b/pkgs/by-name/y4/y4/package.nix
new file mode 100644
index 000000000000..bef811162a6e
--- /dev/null
+++ b/pkgs/by-name/y4/y4/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "y4";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "managarm";
+    repo = "y4";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Pb7pTTPpRkuH24cnscdmHUpegdkZPyXjHBVUmrd6HlY=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    jq
+    pyyaml
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/managarm/y4/releases/tag/${finalAttrs.src.tag}";
+    description = "Purely functional DSL to process YAML";
+    homepage = "https://github.com/managarm/y4";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lzcunt
+    ];
+    mainProgram = "y4";
+  };
+})
