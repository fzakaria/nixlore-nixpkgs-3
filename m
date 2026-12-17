From: "Filip Jani" <54062667+fifal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] photocraft: 0.23.1 -> 0.24.6
Date: Thu, 17 Dec 2026 17:34:59 +0000
Message-ID: <603858.patch.91d3695c5876@nixpkgs.nixlore.dev>
In-Reply-To: <603858@nixpkgs.nixlore.dev>
References: <603858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603858/commits/91d3695c587638c4cc50d317593f4330a4c4e3a9
X-GitHub-Login: fifal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photocraft/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
index ea3832aed102..163684e73c8d 100644
--- a/pkgs/by-name/ph/photocraft/package.nix
+++ b/pkgs/by-name/ph/photocraft/package.nix
@@ -34,7 +34,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "photocraft";
-  version = "0.23.1";
+  version = "0.24.6";
 
   __structuredAttrs = true;
 
@@ -42,10 +42,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "photocraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EhyYkRRQBvVX6CbSJX8gk4UOi/zHlE/jgC8wYUfm0ew=";
+    hash = "sha256-x9Y8LQIQuoEZyIYXjTjbaD26ZWOEqJMDS4jhPA1+wto=";
   };
 
-  cargoHash = "sha256-1L3JH41lUlbGF+Jq+XKb9t32EfvTdSpgd0GkkVPMg5E=";
+  cargoHash = "sha256-fsbGGMrBPgFK6iyuF+yccnrzfPFdP7ETSbJn/Ot0BZI=";
 
   cargoBuildFlags = [
     "--package=photocraft"
@@ -78,12 +78,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     makeWrapper
   ];
 
-  # [[patch.unused]] egui fork entries in Cargo.toml break cargo --offline in the sandbox.
+  # Some [[patch.unused]] entries in Cargo.toml point to forks and break cargo --offline in the sandbox.
   postPatch = ''
-    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider) = /d' Cargo.toml
+    sed -i -E '/^(egui_demo_lib|egui_inspection|egui_system_font_provider|hayro-cmap|hayro-postscript|krilla) = /d' Cargo.toml
 
     # No upstream opt-out yet: https://github.com/storytold/craft-libs/issues/492
-    substituteInPlace crates/engine/src/prefs.rs \
+    substituteInPlace crates/engine-core/src/prefs.rs \
       --replace-fail 'automatically_check_updates: true,' 'automatically_check_updates: false,'
   '';
 
