From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ares-cli: unpin nodejs version
Date: Sun, 20 Dec 2026 04:30:02 +0000
Message-ID: <604937.patch.cc3cc51c659c@nixpkgs.nixlore.dev>
In-Reply-To: <604937@nixpkgs.nixlore.dev>
References: <604937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604937/commits/cc3cc51c659c791c203374ee4dc7677271cd6fc9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 24f8db14be02a69a856fdc59597712343a111463)
---
 pkgs/by-name/ar/ares-cli/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ar/ares-cli/package.nix b/pkgs/by-name/ar/ares-cli/package.nix
index 3ec4664b2428..a3d0e6d18e83 100644
--- a/pkgs/by-name/ar/ares-cli/package.nix
+++ b/pkgs/by-name/ar/ares-cli/package.nix
@@ -3,7 +3,6 @@
   buildNpmPackage,
   fetchFromGitHub,
   nix-update-script,
-  nodejs_22,
 }:
 
 buildNpmPackage rec {
@@ -16,8 +15,6 @@ buildNpmPackage rec {
     hash = "sha256-ziOZb+kzsAge6OxB/Vsaj04duZfeuezZFet2HdXPA58=";
   };
 
-  nodejs = nodejs_22;
-
   dontNpmBuild = true;
   npmDepsHash = "sha256-k8PRP1liSbJze2SHkmvUBqcGuAusnudwgj6ANMu32A8=";
 
