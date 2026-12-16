From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-checker: 0.2.15 -> 0.2.16
Date: Wed, 16 Dec 2026 14:15:48 +0000
Message-ID: <603209.patch.ff37012654dc@nixpkgs.nixlore.dev>
In-Reply-To: <603209@nixpkgs.nixlore.dev>
References: <603209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603209/commits/ff37012654dce9428f4f74c4fc9eafa13f190abb
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/DeterminateSystems/flake-checker/compare/v0.2.15...v0.2.16

Changelog: https://github.com/DeterminateSystems/flake-checker/releases/tag/v0.2.16
(cherry picked from commit f011c7b1ad402f38f1645029273a3d706ac66adb)
---
 pkgs/by-name/fl/flake-checker/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flake-checker/package.nix b/pkgs/by-name/fl/flake-checker/package.nix
index 4f3bf6dc5bc5..54efe2437ecb 100644
--- a/pkgs/by-name/fl/flake-checker/package.nix
+++ b/pkgs/by-name/fl/flake-checker/package.nix
@@ -2,20 +2,23 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "flake-checker";
-  version = "0.2.15";
+  version = "0.2.16";
 
   src = fetchFromGitHub {
     owner = "DeterminateSystems";
     repo = "flake-checker";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-J0RAJJdpKYgMeV8+aojCRKVkXWa4PzdaAJHLjZInB4E=";
+    hash = "sha256-+yW/01TJnzyhj4YPtbvQ4Fz6cB7OFb32MzTA/CstuGM=";
   };
 
-  cargoHash = "sha256-8iHYK8Pf1P4TlfCkFVMeco/sldzAU40jLfod1qcucPg=";
+  cargoHash = "sha256-gkRxnsgH7JHrPHcN++WmmEOdcqB/NyjUv5ZyBkAk+ZU=";
+
+  buildInputs = [ aws-lc ];
 
   meta = {
     description = "Health checks for your Nix flakes";
