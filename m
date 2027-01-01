From: "Piyush Raj" <hello@piyushraj.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] deadlock-mod-manager: allow cef-binary newer than its CEF bindings
Date: Fri, 01 Jan 2027 20:52:40 +0000
Message-ID: <610285.patch.e9bc0924bbfc@nixpkgs.nixlore.dev>
In-Reply-To: <610285@nixpkgs.nixlore.dev>
References: <610285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610285/commits/e9bc0924bbfc6950d04d3a19cfa825c307dcc374
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 3ce01f28fce7..304cdecc7b73 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -51,7 +51,7 @@ let
   tauriCefTag = "tauri-cef-v3.0.0-alpha.27";
 
   cargo-tauri-cef = cargo-tauri.overrideAttrs (
-    finalAttrs: _: {
+    finalAttrs: prevAttrs: {
       version = "2.11.4-cef";
       src = fetchFromGitHub {
         owner = "tauri-apps";
@@ -64,6 +64,12 @@ let
         hash = "sha256-FMC5A4ktEQN/2t8egdil/JuebdxJyDj2Sz5vxNGMngo=";
       };
       patches = [ ];
+      # Skip the ANGLE libraries CEF 152 and later no longer ship
+      postPatch = prevAttrs.postPatch + ''
+        substituteInPlace crates/tauri-bundler/src/bundle/linux/debian.rs \
+          --replace-fail '"libEGL.so",' "" \
+          --replace-fail '"libGLESv2.so",' ""
+      '';
       doCheck = false;
     }
   );
@@ -190,6 +196,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
       # Upstream's CEF Cargo.toml patching
       (cd apps/desktop && bun scripts/cef-patch.ts prepare)
+
+      # Allow a cef-binary newer than the cef-dll-sys bindings
+      substituteInPlace $cargoDepsCopy/*/cef-dll-sys-*/build.rs \
+        --replace-fail \
+          'download_cef::check_archive_json(&package_version, &path.to_string_lossy())?;' \
+          ""
     ''
     + ''
       substituteInPlace $cargoDepsCopy/*/libappindicator-sys-*/src/lib.rs \
