From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/39] flake.nix: Support more systems
Date: Mon, 16 Sep 2019 13:11:37 +0000
Message-ID: <68897.patch.7ff2e743e812@nixpkgs.nixlore.dev>
In-Reply-To: <68897@nixpkgs.nixlore.dev>
References: <68897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68897/commits/7ff2e743e81214665e80dba3462292019999a45a
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 flake.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/flake.nix b/flake.nix
index 599aa0352b70..3f9e22bdae0f 100644
--- a/flake.nix
+++ b/flake.nix
@@ -5,10 +5,17 @@
 
   outputs = { self }:
     let
+
       jobs = import ./pkgs/top-level/release.nix {
         nixpkgs = self;
       };
+
       lib = import ./lib;
+
+      systems = [ "x86_64-linux" "i686-linux" "x86_64-darwin" "aarch64-linux" ];
+
+      forAllSystems = f: lib.genAttrs systems (system: f system);
+
     in
     {
       lib = lib // {
@@ -32,7 +39,7 @@
         }).nixos.manual.x86_64-linux;
       };
 
-      legacyPackages = import ./. { system = "x86_64-linux"; };
+      legacyPackages = forAllSystems (system: import ./. { inherit system; });
 
       nixosModules = {
         notDetected = ./nixos/modules/installer/scan/not-detected.nix;
