From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsi: 0.2.0 -> 0.2.0-unstable-2026-08-06
Date: Sat, 26 Dec 2026 10:18:12 +0000
Message-ID: <607580.patch.9413c3bbbc76@nixpkgs.nixlore.dev>
In-Reply-To: <607580@nixpkgs.nixlore.dev>
References: <607580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607580/commits/9413c3bbbc763a413eb630ccebc6580c1d170588
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dnsi 0.2.0 uses an old version of domain, which doesn't compile with
Rust 1.100.1. Use an unstable revision until the next release.
---
 pkgs/by-name/dn/dnsi/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/dn/dnsi/package.nix b/pkgs/by-name/dn/dnsi/package.nix
index 7b96aedec543..54ebb571ede9 100644
--- a/pkgs/by-name/dn/dnsi/package.nix
+++ b/pkgs/by-name/dn/dnsi/package.nix
@@ -7,19 +7,19 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dnsi";
-  version = "0.2.0";
+  version = "0.2.0-unstable-2026-08-06";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "dnsi";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-HWYn3IHUoH3248ZGCU9JKO3BALZqxiaNX1Q2+bHjw0A=";
+    rev = "1d30d25a15e5ea29f1af93f144623faef1b9693d";
+    hash = "sha256-GLDHoGMMyne7u/RzM+7fsn18dsUABCbPMoigfVvaQhQ=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  cargoHash = "sha256-uIW7EDL2ulg6qDizjw5iHtc5HqyEZDBoXJxWHZOmoqo=";
+  cargoHash = "sha256-kwPP4adSCw9yDeakN+N6zr11TqoKb/89E/STix4WWdA=";
 
   postInstall = ''
     installManPage doc/*.1
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Command line tool to investigate the Domain Name System";
     mainProgram = "dnsi";
     homepage = "https://nlnetlabs.nl/projects/domain/dnsi/";
-    changelog = "https://github.com/NLnetLabs/dnsi/blob/v${finalAttrs.version}/Changelog.md";
+    changelog = "https://github.com/NLnetLabs/dnsi/blob/${finalAttrs.src.rev}/Changelog.md";
     license = lib.licenses.bsd3;
     maintainers = [ lib.maintainers.skyesoss ];
   };
