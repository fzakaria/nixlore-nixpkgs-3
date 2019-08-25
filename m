From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] environment.etc change type: shadow.nix
Date: Sun, 25 Aug 2019 18:40:58 +0000
Message-ID: <67458.patch.4dbde4a98c14@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/4dbde4a98c143454339222c4283fe9ddaaad8b76
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/shadow.nix | 28 +++++++++++-----------------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 8ec4169207db..d0e07fc8d3d3 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -65,23 +65,17 @@ in
       lib.optional (types.shellPackage.check config.users.defaultUserShell)
         config.users.defaultUserShell;
 
-    environment.etc =
-      [ { # /etc/login.defs: global configuration for pwdutils.  You
-          # cannot login without it!
-          source = pkgs.writeText "login.defs" loginDefs;
-          target = "login.defs";
-        }
-
-        { # /etc/default/useradd: configuration for useradd.
-          source = pkgs.writeText "useradd"
-            ''
-              GROUP=100
-              HOME=/home
-              SHELL=${utils.toShellPath config.users.defaultUserShell}
-            '';
-          target = "default/useradd";
-        }
-      ];
+    environment.etc = {
+      # /etc/login.defs: global configuration for pwdutils.  You
+      # cannot login without it!
+      "login.defs".text = loginDefs;
+      # /etc/default/useradd: configuration for useradd.
+      "default/useradd".text = ''
+        GROUP=100
+        HOME=/home
+        SHELL=${utils.toShellPath config.users.defaultUserShell}
+      '';
+    };
 
     security.pam.services =
       { chsh = { rootOK = true; };
