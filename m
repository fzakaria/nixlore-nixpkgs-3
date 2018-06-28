From: "Dave Laing" <dave.laing.80@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Incorporates some review feedback
Date: Thu, 28 Jun 2018 02:30:18 +0000
Message-ID: <42699.patch.2e13eb1f5225@nixpkgs.nixlore.dev>
In-Reply-To: <42699@nixpkgs.nixlore.dev>
References: <42699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42699/commits/2e13eb1f522590c0e2ae1a7ab7d1ac470815965d
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/virtualbox-image.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/virtualbox-image.nix b/nixos/modules/virtualisation/virtualbox-image.nix
index eeaab2eee89f..475852d1546c 100644
--- a/nixos/modules/virtualisation/virtualbox-image.nix
+++ b/nixos/modules/virtualisation/virtualbox-image.nix
@@ -25,21 +25,21 @@ in {
         '';
       };
       vmDerivationName = mkOption {
-        type = types.string;
+        type = types.str;
         default = "nixos-ova-${config.system.nixos.label}-${pkgs.stdenv.system}";
         description = ''
           The name of the derivation for the VirtualBox appliance.
         '';
       };
       vmName = mkOption {
-        type = types.string;
+        type = types.str;
         default = "NixOS ${config.system.nixos.label} (${pkgs.stdenv.system})";
         description = ''
           The name of the VirtualBox appliance.
         '';
       };
       vmFileName = mkOption {
-        type = types.string;
+        type = types.str;
         default = "nixos-${config.system.nixos.label}-${pkgs.stdenv.system}.ova";
         description = ''
           The file name of the VirtualBox appliance.
