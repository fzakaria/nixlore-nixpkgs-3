From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.kicad-skip: init at 0.2.5
Date: Mon, 21 Dec 2026 22:05:22 +0000
Message-ID: <605735.patch.e0e44765030a@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/e0e44765030a3060f70b117e827123eda2908577
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220522.JVkZy42yMJvLKytmKQXxWjqBM0vVXXNECfkmTzIIeic@z>

A dependency of the kicad-mcp-server MCP server, added next.

Co-Authored-By: Claude Opus 5 <noreply@anthropic.com>
---
 .../python-modules/kicad-skip/default.nix     | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/python-modules/kicad-skip/default.nix

diff --git a/pkgs/development/python-modules/kicad-skip/default.nix b/pkgs/development/python-modules/kicad-skip/default.nix
new file mode 100644
index 000000000000..23adb5923443
--- /dev/null
+++ b/pkgs/development/python-modules/kicad-skip/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  sexpdata,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "kicad-skip";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "psychogenic";
+    repo = "kicad-skip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-PFrfaIyh8y9dZNw4oP4IBBIM7PsA5znkDbmMfo8hFT8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ sexpdata ];
+
+  pythonImportsCheck = [ "skip" ];
+
+  meta = {
+    description = "Manipulate KiCad 7+ s-expression schematic, netlist and PCB files";
+    homepage = "https://github.com/psychogenic/kicad-skip";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21fec87f0f3b..d28d0f5c095d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9442,6 +9442,8 @@ self: super: with self; {
     inherit (pkgs) kicad;
   };
 
+  kicad-skip = callPackage ../development/python-modules/kicad-skip { };
+
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
   kinparse = callPackage ../development/python-modules/kinparse { };
