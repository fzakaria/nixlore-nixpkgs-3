From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netsleuth: init at 1.2.0
Date: Tue, 07 Apr 2026 22:24:48 +0000
Message-ID: <413976.r4071665732@nixpkgs.nixlore.dev>
In-Reply-To: <413976@nixpkgs.nixlore.dev>
References: <413976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413976#pullrequestreview-4071665732
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260407222448.6KhmQ2SEjE9cDcUOtenNdQ6VPUZMPfZy68EFZPJOiFU@z>

I'd propose we make it a regular package:

```diff
diff --git a/pkgs/by-name/ne/netsleuth/package.nix b/pkgs/by-name/ne/netsleuth/package.nix
index 98a833401007..fcdf2a8dfe39 100644
--- a/pkgs/by-name/ne/netsleuth/package.nix
+++ b/pkgs/by-name/ne/netsleuth/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  python3Packages,
+  stdenv,
   fetchFromGitHub,
   meson,
   ninja,
@@ -8,19 +8,18 @@
   appstream,
   blueprint-compiler,
   desktop-file-utils,
-  gobject-introspection,
+  python3,
   wrapGAppsHook4,
   libadwaita,
 }:
-python3Packages.buildPythonApplication rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "netsleuth";
   version = "1.1.4";
-  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "vmkspv";
     repo = "netsleuth";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-wlD2hWC3mlgfJc+Ro3TuPBnRRrn+Cc/nyzFWfc2TDaA=";
   };
 
@@ -31,7 +30,7 @@ python3Packages.buildPythonApplication rec {
     appstream
     blueprint-compiler
     desktop-file-utils
-    gobject-introspection
+    (python3.withPackages (ps: [ ps.pygobject3 ]))
     wrapGAppsHook4
   ];
 
@@ -39,20 +38,12 @@ python3Packages.buildPythonApplication rec {
     libadwaita
   ];
 
-  dependencies = with python3Packages; [
-    pygobject3
-  ];
-
-  dontWrapGApps = true;
-
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
-
   meta = {
-    description = "Simple utility for the calculation and analysis of IP subnet values, designed to simplify network configuration tasks";
+    description = "Simple utility for the calculation and analysis of IP subnet values";
     homepage = "https://github.com/vmkspv/netsleuth";
-    changelog = "https://github.com/vmkspv/netsleuth/releases/tag/${src.tag}";
+    changelog = "https://github.com/vmkspv/netsleuth/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ Cameo007 ];
     mainProgram = "netsleuth";
   };
-}
+})
```
