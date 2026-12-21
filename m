From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.kicad-skip: init at 0.2.5
Date: Mon, 21 Dec 2026 22:05:19 +0000
Message-ID: <605735.patch.5b6017fe5ea9@nixpkgs.nixlore.dev>
In-Reply-To: <605735@nixpkgs.nixlore.dev>
References: <605735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605735/commits/5b6017fe5ea9ad13fed4e825da4a045dc5ed9aa6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221220519.r8iy9_oDrL99dO4oe4abyMPK5RXtJ3SsywzuMM-5A20@z>

Assisted-by: Claude Code (Claude Opus 5.6)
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
index 4cb297ca1033..6a697e7aabdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9434,6 +9434,8 @@ self: super: with self; {
 
   kicad-python = callPackage ../development/python-modules/kicad-python { };
 
+  kicad-skip = callPackage ../development/python-modules/kicad-skip { };
+
   kicadcliwrapper = callPackage ../development/python-modules/kicadcliwrapper { };
 
   kinparse = callPackage ../development/python-modules/kinparse { };
