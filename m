From: "Paul Fariello" <paul@fariello.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mempalace: init at 3.12.0
Date: Tue, 28 Apr 2026 10:46:01 +0000
Message-ID: <514385.patch.386f26818b98@nixpkgs.nixlore.dev>
In-Reply-To: <514385@nixpkgs.nixlore.dev>
References: <514385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514385/commits/386f26818b987a57912c4545997037b4e7e94b49
X-GitHub-Login: paulfariello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mempalace/package.nix         |  5 ++
 .../python-modules/mempalace/default.nix      | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/me/mempalace/package.nix
 create mode 100644 pkgs/development/python-modules/mempalace/default.nix

diff --git a/pkgs/by-name/me/mempalace/package.nix b/pkgs/by-name/me/mempalace/package.nix
new file mode 100644
index 000000000000..de0ab560d5c1
--- /dev/null
+++ b/pkgs/by-name/me/mempalace/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.mempalace
diff --git a/pkgs/development/python-modules/mempalace/default.nix b/pkgs/development/python-modules/mempalace/default.nix
new file mode 100644
index 000000000000..12266d5f0b17
--- /dev/null
+++ b/pkgs/development/python-modules/mempalace/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  chromadb,
+  huggingface-hub,
+  numpy,
+  python-dateutil,
+  pyyaml,
+  tokenizers,
+}:
+
+buildPythonPackage rec {
+  pname = "mempalace";
+  version = "3.12.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-9UzTHQUPyMdrqCK8ML6TWA7LuDinpQozXZoRkr0n0zU=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    chromadb
+    huggingface-hub
+    numpy
+    python-dateutil
+    pyyaml
+    tokenizers
+  ];
+
+  pythonImportsCheck = [ "mempalace" ];
+
+  meta = with lib; {
+    description = "Give your AI a memory — mine projects and conversations into a searchable palace";
+    homepage = "https://github.com/MemPalace/mempalace";
+    license = licenses.mit;
+    mainProgram = "mempalace";
+    maintainers = with lib.maintainers; [ paulfariello ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 759840c3e107..078654769240 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11003,6 +11003,8 @@ self: super: with self; {
 
   memory-tempfile = callPackage ../development/python-modules/memory-tempfile { };
 
+  mempalace = callPackage ../development/python-modules/mempalace { };
+
   memray = callPackage ../development/python-modules/memray { };
 
   menshen-client = callPackage ../development/python-modules/menshen-client { };
