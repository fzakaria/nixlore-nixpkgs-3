From: "Alexander Ried" <ried@mytum.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] systemd.nspawn: remove enable option and move instances to top level
Date: Mon, 05 Sep 2016 13:00:26 +0000
Message-ID: <18320.patch.556c18d17509@nixpkgs.nixlore.dev>
In-Reply-To: <18320@nixpkgs.nixlore.dev>
References: <18320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18320/commits/556c18d17509adbbba3af5e2b31a5c4bf5cfc64b
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd-nspawn.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 758c94f93464..2527ab35719b 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -97,9 +97,7 @@ in {
 
   options = {
 
-    systemd.nspawn.enable = mkEnableOption "systemd-nspawn instance configuration";
-
-    systemd.nspawn.instances = mkOption {
+    systemd.nspawn = mkOption {
       default = {};
       type = types.attrsOf types.optionSet;
       options = [ instanceOptions ];
@@ -111,7 +109,7 @@ in {
   config =
     let
       units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg.instances;
-    in mkIf config.systemd.nspawn.enale {
+    in mkIf (cfg != {}) {
 
       environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
 
