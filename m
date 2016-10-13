From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] keystone: cleaning
Date: Thu, 13 Oct 2016 20:29:51 +0000
Message-ID: <19529.patch.9e1cff1d21cb@nixpkgs.nixlore.dev>
In-Reply-To: <19529@nixpkgs.nixlore.dev>
References: <19529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19529/commits/9e1cff1d21cbf561cdefd1b3c237223791776391
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/keystone.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/nixos/modules/virtualisation/keystone.nix b/nixos/modules/virtualisation/keystone.nix
index 5dd40e60b600..a05d28776718 100644
--- a/nixos/modules/virtualisation/keystone.nix
+++ b/nixos/modules/virtualisation/keystone.nix
@@ -6,7 +6,6 @@ let
   cfg = config.virtualisation.keystone;
   keystoneConf = pkgs.writeText "keystone.conf" ''
     [DEFAULT]
-    # TODO: openssl rand -hex 10
     admin_token = ${cfg.adminToken}
     policy_file=${cfg.package}/etc/policy.json
 
@@ -35,12 +34,6 @@ in {
       description = "This option enables Keystone.";
     };
 
-    databaseConnection = mkOption {
-      type = types.string;
-      description = ''
-      '';
-    };
-
     extraConfig = mkOption {
       default = "";
       type = types.lines;
@@ -50,7 +43,7 @@ in {
       '';
     };
 
-        endpointPublic = mkOption {
+    endpointPublic = mkOption {
       type = types.str;
       default = "localhost";
       description = ''
