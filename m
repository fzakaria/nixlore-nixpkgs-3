From: "Matthew Daiter" <matthew@nomoko.camera>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] riak_cs: added authv4 support and fixed advanced.conf
Date: Tue, 28 Feb 2017 19:24:22 +0000
Message-ID: <23293.patch.970fa91b86c2@nixpkgs.nixlore.dev>
In-Reply-To: <23293@nixpkgs.nixlore.dev>
References: <23293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23293/commits/970fa91b86c2cd9d33896ea93702b6b1e11328a7
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/riak-cs.nix | 23 +++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/databases/riak-cs.nix b/nixos/modules/services/databases/riak-cs.nix
index 198efc29222a..1114c626f6bf 100644
--- a/nixos/modules/services/databases/riak-cs.nix
+++ b/nixos/modules/services/databases/riak-cs.nix
@@ -86,6 +86,14 @@ in
         '';
       };
 
+      authV4Enabled = mkOption {
+        type = types.bool;
+        default = true;
+        description = ''
+          Enable V4 signature authorization for clients to use when connecting.
+        '';
+      };
+
       dataDir = mkOption {
         type = types.path;
         default = "/var/db/riak-cs";
@@ -110,13 +118,6 @@ in
         '';
       };
 
-      extraAdvancedConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Additional text to be appended to <filename>advanced.config</filename>.
-        '';
-      };
     };
 
   };
@@ -142,7 +143,13 @@ in
     '';
 
     environment.etc."riak-cs/advanced.config".text = ''
-      ${cfg.extraAdvancedConfig}
+      [
+       {riak_cs,
+        [
+         {stanchion_ssl, ${if cfg.stanchionSsl then "true" else "false"}},
+         {auth_v4_enabled, ${if cfg.authV4Enabled then "true" else "false"}}
+        ]}
+      ].
     '';
 
     users.extraUsers.riak-cs = {
