From: "Felix Plamper" <felix.plamper@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdovi: 3.4.0 -> 3.5.0
Date: Tue, 29 Dec 2026 17:47:27 +0000
Message-ID: <609039.patch.fe083e82de06@nixpkgs.nixlore.dev>
In-Reply-To: <609039@nixpkgs.nixlore.dev>
References: <609039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609039/commits/fe083e82de0648fef94938fc1e0367ce4e7a671b
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Switch from fetchCrate to fetchFromGitHub
- Add passthru.updateScript using nix-update-script
- Add meta.changelog and update meta.homepage
- Add plamper as maintainer
---
 pkgs/by-name/li/libdovi/package.nix | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index f9ac978f8f39..789efdb86843 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -1,25 +1,28 @@
 {
   lib,
   rustPlatform,
-  fetchCrate,
+  fetchFromGitHub,
   cargo-c,
   buildPackages,
   stdenv,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "libdovi";
-  version = "3.4.0";
+  version = "3.5.0";
 
   __structuredAttrs = true;
 
-  src = fetchCrate {
-    pname = "dolby_vision";
-    inherit (finalAttrs) version;
-    hash = "sha256-zYCBT10l4f4TCXzDbg8Uawx06/SylNxc89Yea2WmZuE=";
+  src = fetchFromGitHub {
+    owner = "quietvoid";
+    repo = "dovi_tool";
+    tag = "libdovi-${finalAttrs.version}";
+    hash = "sha256-Gifk4b8ApJzE8BvVJ1gs04qHr1nxwav7+uI86Czb/48=";
   };
 
-  cargoHash = "sha256-UL3+cJqifltgO4es8VLal48E+e7xAlks15HNEhWWDI4=";
+  sourceRoot = "${finalAttrs.src.name}/dolby_vision";
+  cargoHash = "sha256-NOP11AxotMDQZ4sfqhjkHxzfZ6PV5vlyFXabtPiroe8=";
 
   nativeBuildInputs = [ cargo-c ];
 
@@ -41,10 +44,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^libdovi-(.*)$"
+    ];
+  };
+
   meta = {
     description = "C library for Dolby Vision metadata parsing and writing";
-    homepage = "https://crates.io/crates/dolby_vision";
+    homepage = "https://github.com/quietvoid/dovi_tool/tree/main/dolby_vision";
+    changelog = "https://github.com/quietvoid/dovi_tool/blob/libdovi-${finalAttrs.version}/dolby_vision/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ plamper ];
   };
 })
