From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/39] flake.nix: Remove packages, builders outputs
Date: Mon, 16 Sep 2019 13:11:36 +0000
Message-ID: <68897.patch.0bf1ab421bb1@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/0bf1ab421bb166cba1e4aa4f28ea17f2184f9215
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/flake.nix b/flake.nix
index c3defdeceabd..599aa0352b70 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,7 +5,6 @@
 
   outputs = { self }:
     let
-      pkgs = import ./. { system = "x86_64-linux"; };
       jobs = import ./pkgs/top-level/release.nix {
         nixpkgs = self;
       };
@@ -26,10 +25,6 @@
 
       checks.tarball = jobs.tarball;
 
-      builders = {
-        inherit (pkgs) stdenv fetchurl;
-      };
-
       htmlDocs = {
         nixpkgsManual = jobs.manual;
         nixosManual = (import ./nixos/release-small.nix {
@@ -37,11 +32,7 @@
         }).nixos.manual.x86_64-linux;
       };
 
-      packages = {
-        inherit (pkgs) hello nix fuse nlohmann_json boost firefox;
-      };
-
-      legacyPackages = pkgs;
+      legacyPackages = import ./. { system = "x86_64-linux"; };
 
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
