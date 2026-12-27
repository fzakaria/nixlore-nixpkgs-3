From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos-init: add updateScript
Date: Sun, 27 Dec 2026 09:17:00 +0000
Message-ID: <607971.patch.1a3fdcc6ca18@nixpkgs.nixlore.dev>
In-Reply-To: <607971@nixpkgs.nixlore.dev>
References: <607971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607971/commits/1a3fdcc6ca1817be766cceca2a019abdf2966c91
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227091700.WK0vQoBwyX3tmk3SvqwEzC4FF-LagvN0VDmfH-ABU4A@z>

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
