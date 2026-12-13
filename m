From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.12.0 -> 0.13.0
Date: Sun, 13 Dec 2026 01:32:26 +0000
Message-ID: <601629.patch.5b570f36b20b@nixpkgs.nixlore.dev>
In-Reply-To: <601629@nixpkgs.nixlore.dev>
References: <601629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601629/commits/5b570f36b20b28e9514cce1250d8ecea479982a5
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 85af076f57c0..8928e6313b31 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -16,13 +16,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.12.0";
+  version = "0.13.0";
 
   src = fetchFromGitHub {
-    owner = "Watfaq-legacy";
+    owner = "oxi-proxy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FH0Y8KzAEYX4pJs19ycxGfMS6pY/Ln0NbsxAvBxBCz0=";
+    hash = "sha256-cHfstAr56xT8bRRFGdJnFxQbzAE6R1hCHuAz6Dx/Vqc=";
   };
 
   patches = [
@@ -30,13 +30,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./skip-npm-ci.patch
   ];
 
-  cargoHash = "sha256-RNtseWMb9AXLiV2eoGjjrA2swV+QDm617+Ynxplcu7k=";
+  cargoHash = "sha256-h9x6jKbXcD5sK7qmH1VlWptmY+5J8PbQT2juYPyBD20=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
-    hash = "sha256-qqPp+AA+UTXczM42q3yxUkYb96H9cfCaBVGMI+Zn2vU=";
+    hash = "sha256-/OwUSOcT13yfWImq+K3zG/CKnry0LAXJxwF/cwWt6QQ=";
   };
 
   npmRoot = "clash-dashboard";
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Custom protocol, rule based network proxy software";
-    homepage = "https://github.com/Watfaq-legacy/clash-rs";
+    homepage = "https://docs.oxi-proxy.dev/clash/";
     mainProgram = "clash";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
