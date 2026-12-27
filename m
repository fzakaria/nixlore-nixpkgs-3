From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos-init: add updateScript
Date: Sun, 27 Dec 2026 09:17:00 +0000
Message-ID: <607971.patch.cb365ed91f0f@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/cb365ed91f0fd6470dab51c07f1bfe2b91aeb8a0
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-init/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-init/package.nix b/pkgs/by-name/ni/nixos-init/package.nix
index 85d394e10485..1e73a2fd9cde 100644
--- a/pkgs/by-name/ni/nixos-init/package.nix
+++ b/pkgs/by-name/ni/nixos-init/package.nix
@@ -4,14 +4,12 @@
   clippy,
   rustfmt,
   nixosTests,
+  inTreeCargoUpdater,
 }:
 
-let
-  cargoToml = fromTOML (builtins.readFile ./Cargo.toml);
-in
 rustPlatform.buildRustPackage (finalAttrs: {
-  pname = cargoToml.package.name;
-  inherit (cargoToml.package) version;
+  pname = "nixos-init";
+  version = "0.1.0";
 
   __structuredAttrs = true;
 
@@ -27,6 +25,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   stripAllList = [ "bin" ];
 
+  passthru.updateScript = inTreeCargoUpdater {
+    crateDir = ./.;
+    packageFile = ./package.nix;
+  };
+
   passthru.tests = {
     lint-format = finalAttrs.finalPackage.overrideAttrs (
       _: previousAttrs: {
