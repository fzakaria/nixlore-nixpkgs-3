From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.ruida-pa: 0.22.0 -> 0.24.0
Date: Thu, 12 Nov 2026 16:29:38 +0000
Message-ID: <587263.patch.8a0eff115b8d@nixpkgs.nixlore.dev>
In-Reply-To: <587263@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263/commits/8a0eff115b8de1bea42d69bc0633f8b7e49a0797
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261112162938.jUIfMwWdD3i-G8WQxX85_ViLZQWqHjuvI37Vw6JllHs@z>

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/ruida-pa/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/ruida-pa/default.nix b/pkgs/development/python-modules/ruida-pa/default.nix
index 1b344d952392..aeab37e231fc 100644
--- a/pkgs/development/python-modules/ruida-pa/default.nix
+++ b/pkgs/development/python-modules/ruida-pa/default.nix
@@ -11,21 +11,17 @@
 
 buildPythonPackage rec {
   pname = "ruida-pa";
-  version = "0.22.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "ruida_pa";
     inherit version;
-    hash = "sha256-+O1lB9N5xPWU5EZRkj6Eo54Vvp6H4h/GdXUt1rWJesc=";
+    hash = "sha256-DCCLOkK+xQzbrM/BShGod39ezb4I8fAx1UKiN5TNZzs=";
   };
 
   build-system = [ setuptools ];
 
-  # Upstream wants bokeh >= 3.9; nixpkgs is on 3.8.x and rayforge does not use
-  # the bokeh-backed visualisation.
-  pythonRelaxDeps = [ "bokeh" ];
-
   dependencies = [
     bokeh
     pyserial
@@ -33,8 +29,7 @@ buildPythonPackage rec {
     textual
   ];
 
-  # The distribution is named ruida-pa but installs the ruidadriver package.
-  pythonImportsCheck = [ "ruidadriver" ];
+  pythonImportsCheck = [ "ruida_pa" ];
 
   meta = {
     description = "Analyzer for the binary Ruida CNC controller protocol";
