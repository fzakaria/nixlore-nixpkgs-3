From: "Abreu" <316380489+o-abreu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tessen: 2.2.3 -> 2.3.0
Date: Mon, 28 Dec 2026 12:49:13 +0000
Message-ID: <608461.patch.7efad1519fed@nixpkgs.nixlore.dev>
In-Reply-To: <608461@nixpkgs.nixlore.dev>
References: <608461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608461/commits/7efad1519fedf3fe68ec3dbb43bf6b00cb1e3eff
X-GitHub-Login: o-abreu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream (git.sr.ht/~ayushnix/tessen and its codeberg/github mirrors) was
archived on 2025-05-01, so the source switches to a maintained fork that
carries the preserved upstream history:
https://github.com/o-abreu/tessen

v2.3.0 adds the passage backend (the age-based pass fork): backend
auto-detection now covers pass, gopass and passage, passage files are
listed as '*.age' under PASSAGE_DIR, and -p/--pass (and the pass_backend
config key) also accept the path to a backend executable. The detection
order is unchanged, so nothing moves for pass and gopass users.

The programs wrapped into tessen's PATH are now selectable at packaging
time via callPackage overrides: passBackend (default: pass; null = wrap
nothing, rely on the user's PATH or the -p flag) and dmenuBackend
(default: bemenu; null = same). The defaults keep today's closure and
behavior unchanged.
---
 pkgs/by-name/te/tessen/package.nix | 61 ++++++++++++++++++++++--------
 1 file changed, 45 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/te/tessen/package.nix b/pkgs/by-name/te/tessen/package.nix
index 3aeabcab4117..431efbe052c8 100644
--- a/pkgs/by-name/te/tessen/package.nix
+++ b/pkgs/by-name/te/tessen/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  fetchFromSourcehut,
+  fetchFromGitHub,
   makeWrapper,
   installShellFiles,
   wtype,
@@ -9,17 +9,28 @@
   pass,
   bemenu,
   scdoc,
+  # Packaging-time choice of the programs wrapped into tessen's PATH, e.g.
+  # `tessen.override { passBackend = pkgs.passage; dmenuBackend = pkgs.fuzzel; }`.
+  # Set either to `null` to wrap nothing and let tessen's auto-detection find
+  # them on the user's PATH (or point it at any backend executable with
+  # `tessen -p /path/to/exe`).
+  passBackend ? pass,
+  dmenuBackend ? bemenu,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tessen";
-  version = "2.2.3";
+  version = "2.3.0";
 
-  src = fetchFromSourcehut {
-    owner = "~ayushnix";
+  # INFO: Upstream (git.sr.ht/~ayushnix/tessen, mirrored on codeberg and
+  #       github) was archived on 2025-05-01. This fork continues maintenance
+  #       on the preserved upstream history; v2.3.0 adds the `passage`
+  #       backend and backend executable paths.
+  src = fetchFromGitHub {
+    owner = "o-abreu";
     repo = "tessen";
-    rev = "v${version}";
-    hash = "sha256-mVGsI1JBG7X8J7gqocdfxWuTVSZpxS23QPGHCUofvV8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-DjtHdUO0/hw2J1yKkfm6zf02DhxMr3ugb406m9BOtac=";
   };
 
   nativeBuildInputs = [
@@ -28,18 +39,23 @@ stdenvNoCC.mkDerivation rec {
     scdoc
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   dontBuild = true;
 
   installPhase = ''
     runHook preInstall
     install -D tessen $out/bin/tessen
     wrapProgram $out/bin/tessen --prefix PATH : ${
-      lib.makeBinPath [
-        bemenu
-        pass
-        wtype
-        wl-clipboard
-      ]
+      lib.makeBinPath (
+        [
+          wtype
+          wl-clipboard
+        ]
+        ++ lib.optional (passBackend != null) passBackend
+        ++ lib.optional (dmenuBackend != null) dmenuBackend
+      )
     }
     runHook postInstall
   '';
@@ -55,11 +71,24 @@ stdenvNoCC.mkDerivation rec {
   '';
 
   meta = {
-    homepage = "https://git.sr.ht/~ayushnix/tessen";
-    description = "Interactive menu to autotype and copy Pass and GoPass data";
+    homepage = "https://github.com/o-abreu/tessen";
+    changelog = "https://github.com/o-abreu/tessen/releases/tag/v${finalAttrs.version}";
+    description = "Interactive menu to autotype and copy Pass, GoPass and Passage data";
+    longDescription = ''
+      tessen is a bash script that autotypes and copies data from
+      password-store (pass), gopass and passage files on Wayland. The store
+      backend and dmenu are auto-detected, and can be selected at runtime with
+      `-p`/`-d` (including the path to a backend executable, e.g.
+      `tessen -p /path/to/passage`).
+
+      The programs wrapped into tessen's PATH can be chosen at packaging time
+      with `tessen.override { passBackend = pkgs.passage; dmenuBackend =
+      pkgs.fuzzel; }` (or set either to `null` to wrap nothing and rely on the
+      user's PATH).
+    '';
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ monaaraj ];
     mainProgram = "tessen";
   };
-}
+})
