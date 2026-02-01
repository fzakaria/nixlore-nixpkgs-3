From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.trame-vuetify: init at 3.3.0
Date: Sun, 01 Feb 2026 22:45:35 +0000
Message-ID: <486070.patch.65ecc6aec75f@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/65ecc6aec75f4d1fd22adf905475061de90b870b
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vuetify/default.nix  | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vuetify/default.nix

diff --git a/pkgs/development/python-modules/trame-vuetify/default.nix b/pkgs/development/python-modules/trame-vuetify/default.nix
new file mode 100644
index 000000000000..fb69c21da108
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vuetify/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+  wheel,
+
+  # dependencies
+  trame-client,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-vuetify";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_vuetify";
+    hash = "sha256-ze+DFtfnEApqNaptdt0DJjlWBBtTRXi6khjzFv/H2fk=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ trame-client ];
+
+  postPatch = ''
+    # Ensure PEP 420 namespace package layout (split across trame-* packages)
+    find trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_vuetify"
+    "trame_vuetify.module"
+    "trame_vuetify.ui"
+    "trame_vuetify.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Vuetify widgets for trame";
+    homepage = "https://github.com/Kitware/trame-vuetify";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c38f37d936d4..5dffe1cf849e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21596,6 +21596,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
