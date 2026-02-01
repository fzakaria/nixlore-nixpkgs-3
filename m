From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] python3Packages.trame-client: init at 4.1.5
Date: Sun, 01 Feb 2026 22:45:31 +0000
Message-ID: <486070.patch.c2a071f4ba4c@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/c2a071f4ba4cd6ace5461187e89faf68b413c39e
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-client/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-client/default.nix

diff --git a/pkgs/development/python-modules/trame-client/default.nix b/pkgs/development/python-modules/trame-client/default.nix
new file mode 100644
index 000000000000..9dcb9107628a
--- /dev/null
+++ b/pkgs/development/python-modules/trame-client/default.nix
@@ -0,0 +1,49 @@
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
+  trame-common,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-client";
+  version = "4.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_client";
+    hash = "sha256-tRd1ii7nl5IvaAXYSCA1u9TQHJDblrfuhq+NusZtgTE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ trame-common ];
+
+  postPatch = ''
+    find src/trame -type f -name '__init__.py' -delete
+  '';
+
+  pythonImportsCheck = [
+    "trame_client"
+    "trame_client.encoders"
+    "trame_client.module"
+    "trame_client.ui"
+    "trame_client.utils"
+    "trame_client.widgets"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Internal client of trame";
+    homepage = "https://github.com/Kitware/trame-client";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9049883982ff..d54f9e2abd65 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21586,6 +21586,8 @@ self: super: with self; {
 
   trakit = callPackage ../development/python-modules/trakit { };
 
+  trame-client = callPackage ../development/python-modules/trame-client { };
+
   trame-common = callPackage ../development/python-modules/trame-common { };
 
   trampoline = callPackage ../development/python-modules/trampoline { };
