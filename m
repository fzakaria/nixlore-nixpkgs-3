From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] python3Packages.trame: init at 4.0.0
Date: Sun, 01 Feb 2026 22:45:34 +0000
Message-ID: <486070.patch.f4e3e0046d73@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/f4e3e0046d73904271b6c431b1d58f86e82b73ff
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame/default.nix          | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame/default.nix

diff --git a/pkgs/development/python-modules/trame/default.nix b/pkgs/development/python-modules/trame/default.nix
new file mode 100644
index 000000000000..eaa913b929f0
--- /dev/null
+++ b/pkgs/development/python-modules/trame/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  pyyaml,
+  trame-server,
+  trame-client,
+  trame-common,
+  wslink,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame";
+  version = "4.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame";
+    hash = "sha256-FIzdELRjZTnjdaiYwW3xOdegPzz4oYbL1aI8QtdjprM=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    trame-server
+    trame-client
+    trame-common
+    wslink
+    pyyaml
+  ];
+
+  preBuild = ''
+    # Ensure PEP 420 namespace package layout (split across trame-* packages)
+    for d in src/trame src/trame/modules src/trame/ui src/trame/widgets; do
+      rm "$d/__init__.py"
+    done
+  '';
+
+  pythonImportsCheck = [
+    "trame"
+    "trame.app"
+    "trame.assets"
+    "trame.modules"
+    "trame.tools"
+    "trame.ui"
+    "trame.utils"
+    "trame.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Framework to build applications in plain Python";
+    homepage = "https://github.com/Kitware/trame";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c4eb33bab077..c38f37d936d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21586,6 +21586,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame = callPackage ../development/python-modules/trame { };
+
   trame-client = callPackage ../development/python-modules/trame-client { };
 
   trame-common = callPackage ../development/python-modules/trame-common { };
