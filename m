From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.trame-vtk: init at 2.11.17
Date: Sun, 01 Feb 2026 22:45:36 +0000
Message-ID: <486070.patch.53f17a8ebd09@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/53f17a8ebd09091a042a99cecb58943479904017
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-vtk/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-vtk/default.nix

diff --git a/pkgs/development/python-modules/trame-vtk/default.nix b/pkgs/development/python-modules/trame-vtk/default.nix
new file mode 100644
index 000000000000..5d15165224c1
--- /dev/null
+++ b/pkgs/development/python-modules/trame-vtk/default.nix
@@ -0,0 +1,52 @@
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
+  trame-client,
+  vtk,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-vtk";
+  version = "2.11.17";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_vtk";
+    hash = "sha256-Nn75ZQXyfWoBwDzcSo/j+IlJmNK2tiNRLvB8H+cWyro=";
+  };
+
+  build-system = [ hatchling ];
+
+  propagatedBuildInputs = [
+    trame-client
+    vtk
+  ];
+
+  postPatch = ''
+    # Ensure PEP 420 namespace package layout (split across trame-* packages)
+    find src/trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_vtk"
+    "trame_vtk.modules"
+    "trame_vtk.tools"
+    "trame_vtk.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VTK widgets for trame";
+    homepage = "https://github.com/Kitware/trame-vtk";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5dffe1cf849e..5fa47a8a2eea 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21596,6 +21596,8 @@ self: super: with self; {
 
   trame-server = callPackage ../development/python-modules/trame-server { };
 
+  trame-vtk = callPackage ../development/python-modules/trame-vtk { };
+
   trame-vuetify = callPackage ../development/python-modules/trame-vuetify { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
