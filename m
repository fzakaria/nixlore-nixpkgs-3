From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] python3Packages.trame-components: init at 2.5.0
Date: Sun, 01 Feb 2026 22:45:32 +0000
Message-ID: <486070.patch.0f9e173cef5f@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/0f9e173cef5f9a60e18cae3400a5497bfa585a83
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../trame-components/default.nix              | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-components/default.nix

diff --git a/pkgs/development/python-modules/trame-components/default.nix b/pkgs/development/python-modules/trame-components/default.nix
new file mode 100644
index 000000000000..6952443010c9
--- /dev/null
+++ b/pkgs/development/python-modules/trame-components/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  trame-client,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-components";
+  version = "2.5.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame-components";
+    hash = "sha256-33odOHuYxd1xaZc3gE9SiJV8o3DrGmC75A6Jofn2KxI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ trame-client ];
+
+  postPatch = ''
+    find trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_components.module"
+    "trame_components.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Core widgets for trame";
+    homepage = "https://github.com/kitware/trame-components";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d54f9e2abd65..51559873b9c3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21590,6 +21590,8 @@ self: super: with self; {
 
   trame-common = callPackage ../development/python-modules/trame-common { };
 
+  trame-components = callPackage ../development/python-modules/trame-components { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
