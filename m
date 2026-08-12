From: "lzcunt" <lzcunt@rawr.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xbstrap: init at 0.40
Date: Wed, 12 Aug 2026 14:38:33 +0000
Message-ID: <551905.patch.755efe83b584@nixpkgs.nixlore.dev>
In-Reply-To: <551905@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905/commits/755efe83b584c9be0d0fc8c8104730e870680007
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xb/xbstrap/package.nix | 47 +++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/xb/xbstrap/package.nix

diff --git a/pkgs/by-name/xb/xbstrap/package.nix b/pkgs/by-name/xb/xbstrap/package.nix
new file mode 100644
index 000000000000..a0a1893aadf0
--- /dev/null
+++ b/pkgs/by-name/xb/xbstrap/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchPypi,
+  y4,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "xbstrap";
+  version = "0.40";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-e6o70XWvchycb47eM35TkAKPKYpKJ3OAvLFnvCg07rE=";
+  };
+
+  postPatch = ''
+    substituteInPlace xbstrap/base.py \
+      --replace-fail 'y4_args = ["y4"]' 'y4_args = ["${lib.getBin y4}"]'
+  '';
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    colorama
+    jsonschema
+    pyyaml
+    zstandard
+  ];
+
+  __structuredAttrs = true;
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/managarm/xbstrap/releases/tag/v${finalAttrs.version}";
+    description = "Build system for OS distributions";
+    homepage = "https://github.com/managarm/xbstrap";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lzcunt
+    ];
+    mainProgram = "xbstrap";
+  };
+})
