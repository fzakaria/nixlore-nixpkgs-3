From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karere: 3.1.1 -> 4.7.1
Date: Tue, 24 Nov 2026 15:52:15 +0000
Message-ID: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
In-Reply-To: <592630@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630/commits/cadad4263b3073cfd263baf30410f01a9e8eee8c
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  3 +
 pkgs/by-name/ka/karere/package.nix   | 96 ++++++++++++++++++++++------
 2 files changed, 78 insertions(+), 21 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index ef95cb070426..ade823cb7f60 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -97,6 +97,9 @@
   The GNOME Shell extension requires GNOME Shell 51.
   On first start, the daemon offers to migrate the existing history to one of the new storage backends (text or SQLite, optionally encrypted); declining the dialog keeps the current format.
 
+- `karere` has been updated to 4.x, a rewrite that replaces WebKitGTK with the Chromium Embedded Framework.
+  Accounts are not migrated from 3.x and have to be linked again.
+
 ## Other Notable Changes {#sec-nixpkgs-release-27.05-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index b878da24fc4d..b05a1b5bde15 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchzip,
   cargo,
   meson,
   ninja,
@@ -12,15 +13,52 @@
   blueprint-compiler,
   desktop-file-utils,
   libadwaita,
-  webkitgtk_6_0,
-  glib-networking,
-  gst_all_1,
+  libpulseaudio,
+  cef-binary,
   nix-update-script,
 }:
 
+let
+  selectSystem =
+    attrs:
+    attrs.${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+
+  # Upstream's CEF build adds H.264/AAC and fixes high idle CPU use.
+  cef = cef-binary.overrideAttrs (
+    finalAttrs: _: {
+      pname = "karere-cef";
+      # Keep in sync with cef-dll-sys in Cargo.lock.
+      version = "156.0.31";
+
+      src = fetchzip {
+        url = "https://github.com/tobagin/karere/releases/download/cef-${finalAttrs.version}-proprietary-codecs/cef_binary_${finalAttrs.version}%2Bge603d97%2Bchromium-156.0.8078.100_${
+          selectSystem {
+            aarch64-linux = "linuxarm64";
+            x86_64-linux = "linux64";
+          }
+        }_minimal.zip";
+        hash = selectSystem {
+          aarch64-linux = "sha256-BgreZrMVao+yp1kvQElosnycpcwfACkvPdr5YxDsL98=";
+          x86_64-linux = "sha256-HQdjDJl4XvSOAhlEcL9aeJVeTtPogIzw/rqh+M1wcek=";
+        };
+      };
+
+      # Flat layout with archive.json, as cef-dll-sys expects in CEF_PATH. CEF
+      # looks up its resources next to libcef.so.
+      postInstall = ''
+        find $out -mindepth 1 -delete
+        mv Release/* Resources/* include $out/
+        echo '{"type":"minimal","name":"cef_binary_${finalAttrs.version}","sha1":""}' > $out/archive.json
+        patchelf --add-rpath "${lib.makeLibraryPath [ libpulseaudio ]}" $out/libcef.so
+      '';
+
+      stripDebugList = [ "." ];
+    }
+  );
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "karere";
-  version = "3.1.1";
+  version = "4.7.1";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,14 +66,25 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "tobagin";
     repo = "karere";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VJGTpkMkYKvU/I/DoyBMD9deciLzmrs48If1wQutvnE=";
+    hash = "sha256-d6pfV5FXJYPrKktGEjYt7D+IJqXkFbz4h/VfHC6u2Gk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-48ai2Jf/Uo+sXsT78v4usVEAn1zV/YVz4FZZs2ZZDa8=";
+    hash = "sha256-XCOV0fKVUVk2PTM9BarwyKMv9lws+M79oXei1KNGSE0=";
   };
 
+  # Upstream targets Flatpak, so point its /app and development paths at $out.
+  postPatch = ''
+    # Always take the Flatpak branch for the locale directory, as the other
+    # branch looks in ./locale relative to the working directory.
+    substituteInPlace src/main.rs \
+      --replace-fail 'std::env::var("FLATPAK_ID").is_ok()' 'true' \
+      --replace-fail '"/app/share/karere/locale"' "\"$out/share/locale\""
+    substituteInPlace src/actions.rs \
+      --replace-fail '"/usr".into()' "\"$out\".into()"
+  '';
+
   nativeBuildInputs = [
     cargo
     meson
@@ -50,34 +99,39 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libadwaita
-    webkitgtk_6_0
-    glib-networking
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-libav
-  ]);
+    finalAttrs.passthru.cef
+  ];
+
+  env.CEF_PATH = finalAttrs.passthru.cef;
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --set FLATPAK_ID io.github.tobagin.karere
+  # Assert that cef-dll-sys and passthru.cef use the same CEF version.
+  preConfigure = ''
+    cefVersion=$(
+      grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
+        sed -nE 's/^version = ".*\+(.*)"$/\1/p'
     )
+
+    if [ "$cefVersion" != "${finalAttrs.passthru.cef.version}" ]; then
+      echo "karere: Cargo.lock wants CEF '$cefVersion', but passthru.cef is ${finalAttrs.passthru.cef.version}" >&2
+      exit 1
+    fi
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    inherit cef;
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "Gtk4 Whatsapp client";
     homepage = "https://github.com/tobagin/karere";
     changelog = "https://github.com/tobagin/karere/blob/${finalAttrs.src.rev}/CHANGELOG.md";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       marcel
       aleksana
     ];
     mainProgram = "karere";
+    inherit (finalAttrs.passthru.cef.meta) platforms;
   };
 })
