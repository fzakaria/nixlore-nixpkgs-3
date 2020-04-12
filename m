From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] Make sure picard and arandr dont wrap python scripts, letting wrapGeneric do the job
Date: Sun, 12 Apr 2020 20:51:20 +0000
Message-ID: <85103.patch.f50caf8299ac@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103/commits/f50caf8299acb8a138e0a20b1eb887ab00b8826b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/picard/default.nix | 1 +
 pkgs/tools/X11/arandr/default.nix          | 2 ++
 pkgs/top-level/all-packages.nix            | 3 ---
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index 8a5c947d3d39..0c612338361f 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -45,6 +45,7 @@ in pythonPackages.buildPythonApplication rec {
     substituteInPlace setup.cfg --replace "‘" "'"
   '';
 
+  dontWrapPythonPrograms = (qt5.wrapQtAppsHook == null);
   # In order to spare double wrapping, we use:
   preFixup = ''
     makeWrapperArgs+=("''${qtWrapperArgs[@]}")
diff --git a/pkgs/tools/X11/arandr/default.nix b/pkgs/tools/X11/arandr/default.nix
index 94e3ac36d078..853d18e09bec 100644
--- a/pkgs/tools/X11/arandr/default.nix
+++ b/pkgs/tools/X11/arandr/default.nix
@@ -23,6 +23,8 @@ in buildPythonApplication rec {
   # no tests
   doCheck = false;
 
+  dontWrapPythonPrograms = (wrapGAppsHook == null);
+
   # hook for gobject-introspection doesn't like strictDeps
   # https://github.com/NixOS/nixpkgs/issues/56943
   strictDeps = false;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a7fcc616622..ea6d2e744ef8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21223,9 +21223,6 @@ in
       qt5 = qt5 // {
         wrapQtAppsHook = null;
       };
-    }).overrideAttrs(oldAttrs: {
-      preFixup = "";
-      dontWrapPythonPrograms = true;
     })
   ) { };
 
