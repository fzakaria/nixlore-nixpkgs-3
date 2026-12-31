From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riffdiff: 3.7.0 -> 3.7.1
Date: Thu, 31 Dec 2026 20:29:41 +0000
Message-ID: <609940.patch.2176e2ab078b@nixpkgs.nixlore.dev>
In-Reply-To: <609940@nixpkgs.nixlore.dev>
References: <609940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609940/commits/2176e2ab078bbaff3a13d522653c2c46f41fd09f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/walles/riff/compare/3.7.0...3.7.1

Changelog: https://github.com/walles/riff/releases/tag/3.7.1
---
 pkgs/by-name/ri/riffdiff/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ri/riffdiff/package.nix b/pkgs/by-name/ri/riffdiff/package.nix
index 73238010c0cd..3140ee707c77 100644
--- a/pkgs/by-name/ri/riffdiff/package.nix
+++ b/pkgs/by-name/ri/riffdiff/package.nix
@@ -9,18 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "riffdiff";
-  version = "3.7.0";
+  version = "3.7.1";
 
   src = fetchFromGitHub {
     owner = "walles";
     repo = "riff";
     tag = finalAttrs.version;
-    hash = "sha256-HODY43et4YYcxp2E7G414auTWh1PSWeAuKRXtltVkU4=";
+    hash = "sha256-gSPyxkAGEXFNz9upaF+e+NYPvkO7mcsBxQv2ULBTki4=";
   };
 
-  patches = [ ./0001-Fix-test_testdata_examples-for-Rust-1.100.patch ];
-
-  cargoHash = "sha256-YhXlMDR8AdLXBKOuC5rF8l0ltrizyeZrN49AaoQwIEc=";
+  cargoHash = "sha256-aVsrqHD0dXT3VH3GlQYJYk1I47FWmQK4xWK+9PmUg2A=";
 
   passthru = {
     tests.version = testers.testVersion { package = riffdiff; };
