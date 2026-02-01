From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python3Packages.trame-common: init at 1.3.2
Date: Sun, 01 Feb 2026 22:45:30 +0000
Message-ID: <486070.patch.bb31f2188fb6@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/bb31f2188fb6ee3d94dfa2b19e45fd5880b139cc
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-common/default.nix   | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-common/default.nix

diff --git a/pkgs/development/python-modules/trame-common/default.nix b/pkgs/development/python-modules/trame-common/default.nix
new file mode 100644
index 000000000000..8e47b370de06
--- /dev/null
+++ b/pkgs/development/python-modules/trame-common/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build
+  hatchling,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-common";
+  version = "1.3.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_common";
+    hash = "sha256-8aUoIEVp06eZbGo+/rT+OJPrBZ4oXnT8mw/JE8qSvds=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "trame_common" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Dependency less classes and functions for trame";
+    homepage = "https://github.com/Kitware/trame-common";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4cb297ca1033..9049883982ff 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21586,6 +21586,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame-common = callPackage ../development/python-modules/trame-common { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
