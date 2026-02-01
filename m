From: "cjshearer" <cjshearer@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] python3Packages.trame-server: init at 4.2.0
Date: Sun, 01 Feb 2026 22:45:33 +0000
Message-ID: <486070.patch.287207497361@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070/commits/28720749736138367b531413c81317262355fe19
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trame-server/default.nix   | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/trame-server/default.nix

diff --git a/pkgs/development/python-modules/trame-server/default.nix b/pkgs/development/python-modules/trame-server/default.nix
new file mode 100644
index 000000000000..d479bf203ac1
--- /dev/null
+++ b/pkgs/development/python-modules/trame-server/default.nix
@@ -0,0 +1,54 @@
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
+  more-itertools,
+  trame-common,
+  wslink,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "trame-server";
+  version = "4.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) version;
+    pname = "trame_server";
+    hash = "sha256-nrF3cOyPAto8qCQtrC9EPGzSJvV0oB+omI0KGrjdZ3c=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    more-itertools
+    trame-common
+    wslink
+  ];
+
+  pythonImportsCheck = [
+    "trame_server"
+    "trame_server.client"
+    "trame_server.controller"
+    "trame_server.core"
+    "trame_server.http"
+    "trame_server.protocol"
+    "trame_server.state"
+    "trame_server.ui"
+    "trame_server.utils"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Internal server side implementation of trame";
+    homepage = "https://github.com/Kitware/trame-server";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ cjshearer ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 51559873b9c3..c4eb33bab077 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21592,6 +21592,8 @@ self: super: with self; {
 
   trame-components = callPackage ../development/python-modules/trame-components { };
 
+  trame-server = callPackage ../development/python-modules/trame-server { };
+
   trampoline = callPackage ../development/python-modules/trampoline { };
 
   transaction = callPackage ../development/python-modules/transaction { };
