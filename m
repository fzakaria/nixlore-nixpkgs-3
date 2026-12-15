From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.ai-usagebar: init at 1.59.0
Date: Tue, 15 Dec 2026 19:41:10 +0000
Message-ID: <602920.patch.c129217807a0@nixpkgs.nixlore.dev>
In-Reply-To: <602920@nixpkgs.nixlore.dev>
References: <602920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602920/commits/c129217807a0962a408181a1c691298b426c96a4
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (GPT-6.1 Sol)
---
 .../gnome/extensions/ai-usagebar/default.nix  | 66 +++++++++++++++++++
 .../gnome/extensions/manuallyPackaged.nix     |  1 +
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/desktops/gnome/extensions/ai-usagebar/default.nix

diff --git a/pkgs/desktops/gnome/extensions/ai-usagebar/default.nix b/pkgs/desktops/gnome/extensions/ai-usagebar/default.nix
new file mode 100644
index 000000000000..8bc1478aeddd
--- /dev/null
+++ b/pkgs/desktops/gnome/extensions/ai-usagebar/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  ai-usagebar,
+  glib,
+  nodejs,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "gnome-shell-extension-ai-usagebar";
+  inherit (ai-usagebar) version src;
+
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/gnome-extension";
+
+  nativeBuildInputs = [ glib ];
+  nativeCheckInputs = [ nodejs ];
+
+  postPatch = ''
+    substituteInPlace command.js prefs.js \
+      --replace-fail "GLib.find_program_in_path('ai-usagebar')" \
+                     "'${lib.getExe ai-usagebar}'"
+    substituteInPlace extension.js prefs.js \
+      --replace-fail "GLib.find_program_in_path('ai-usagebar-tui')" \
+                     "'${lib.getExe' ai-usagebar "ai-usagebar-tui"}'"
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    glib-compile-schemas --strict schemas
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    node --test *.test.mjs
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    dest="$out/share/gnome-shell/extensions/${finalAttrs.passthru.extensionUuid}"
+    install -Dm644 -t "$dest" metadata.json stylesheet.css
+    find . -maxdepth 1 -name '*.js' -exec install -Dm644 -t "$dest" {} +
+    install -Dm644 -t "$dest/icons" icons/*.svg
+    install -Dm644 -t "$dest/schemas" schemas/*
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    extensionUuid = "ai-usagebar@akitaonrails.github.io";
+    extensionPortalSlug = "ai-usagebar";
+  };
+
+  meta = {
+    description = "AI plan usage indicator and desktop widget for GNOME Shell";
+    homepage = "https://github.com/akitaonrails/ai-usagebar/tree/main/gnome-extension";
+    inherit (ai-usagebar.meta) changelog license;
+    maintainers = with lib.maintainers; [ dyegoaurelio ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
index c815bf760c39..0fc253651b78 100644
--- a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
+++ b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
@@ -1,5 +1,6 @@
 { callPackage }:
 {
+  "ai-usagebar@akitaonrails.github.io" = callPackage ./ai-usagebar { };
   "arcmenu@arcmenu.com" = callPackage ./arcmenu { };
   "argos@pew.worldwidemann.com" = callPackage ./argos { };
   "EasyScreenCast@iacopodeenosee.gmail.com" = callPackage ./EasyScreenCast { };
