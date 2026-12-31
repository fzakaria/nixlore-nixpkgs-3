From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readest: 0.12.26 -> 0.12.36
Date: Thu, 31 Dec 2026 07:44:28 +0000
Message-ID: <609736.patch.ed51fa092973@nixpkgs.nixlore.dev>
In-Reply-To: <609736@nixpkgs.nixlore.dev>
References: <609736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609736/commits/ed51fa092973704501dbb5b0b3b5447534d4d7f5
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Diff: https://github.com/readest/readest/compare/v0.12.26...v0.12.36
- Changelog: https://github.com/readest/readest/releases/tag/v0.12.36

Notes:

- `aws-lc` was added for post-quantum support [1] and upstream
  bundles it for device compatibility [2]. For the platforms we
  currently support, this isn't a concern, so we use the system one.
- `cmake` is required for bundled libopus [3]

[1]: https://github.com/readest/readest/commit/cd8ee43c7f7c26b57bde7bb48e7188b9e7cb7156
[2]: https://github.com/readest/readest/commit/4789138409dfd02f139dd6afb90eee2f0dd1bba8
[3]: https://github.com/readest/readest/commit/3e51508bb0db62f254119f9b46676438ec707f85

Assisted-by: `DeepSeek V4.1 Flash 1214` in investigating and fixing
build failures.
---
 pkgs/by-name/re/readest/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
index 1d762bd15355..d5a1a1b085ad 100644
--- a/pkgs/by-name/re/readest/package.nix
+++ b/pkgs/by-name/re/readest/package.nix
@@ -1,12 +1,15 @@
 {
   alsa-lib,
+  aws-lc,
   autoPatchelfHook,
   cargo-tauri,
   cef-binary,
+  cmake,
   fetchFromGitHub,
   fetchPnpmDeps,
   gtk3,
   lib,
+  libayatana-appindicator,
   libpulseaudio,
   librsvg,
   libx11,
@@ -27,13 +30,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "readest";
-  version = "0.12.26";
+  version = "0.12.36";
 
   src = fetchFromGitHub {
     owner = "readest";
     repo = "readest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iwV26TF7/TOxIS0eghfxdkILt+DfFD1eMoJbofzZ8Us=";
+    hash = "sha256-gg4uQJ3NpnqUTrKM4msTI7MG7JbweAXEqVC9nvoQp9Y=";
     fetchSubmodules = true;
   };
 
@@ -62,11 +65,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     inherit (finalAttrs) pname src version;
     pnpm = pnpm_11;
     fetcherVersion = 5;
-    hash = "sha256-IKEhkEWNI1jclessSFKxUNmDnGtiLRhntVX9tEzeC2Y=";
+    hash = "sha256-Gc5wcIRIjhXnTGr0eEQ0A/8KBowD8K7c2nMBIwSEs4A=";
   };
 
   cargoRoot = "../..";
-  cargoHash = "sha256-ojlnuxI5XFLRGFU3Y9PRVeMjYo05myeqWrTzpUEZE8M=";
+  cargoHash = "sha256-iq8I6cYZcAz3fo7iNRhOgnomMZ9GG+iSebIbxvzBUNs=";
 
   buildAndTestSubdir = "src-tauri";
 
@@ -112,6 +115,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     autoPatchelfHook
     cargo-tauri.hook
+    cmake # for bundled libopus
     nodejs
     pkg-config
     pnpm_11
@@ -122,7 +126,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    aws-lc
     gtk3
+    libayatana-appindicator # Tauri CLI counts the Windows-only tray-icon feature
     librsvg
     openssl
   ];
