From: "Alex Rice" <alexrice999@hotmail.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/36] environment.etc change type: fcron.nix
Date: Sun, 25 Aug 2019 18:40:44 +0000
Message-ID: <67458.patch.94743dfa8c77@nixpkgs.nixlore.dev>
In-Reply-To: <67458@nixpkgs.nixlore.dev>
References: <67458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67458/commits/94743dfa8c77cc638974d25a36beac97373338e8
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/fcron.nix | 54 ++++++++++-----------
 1 file changed, 27 insertions(+), 27 deletions(-)

diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index f77b3bcd5921..7388dd442823 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -21,11 +21,11 @@ let
     '';
 
   allowdeny = target: users:
-    { source = pkgs.writeText "fcron.${target}" (concatStringsSep "\n" users);
-      target = "fcron.${target}";
-      mode = "644";
-      gid = config.ids.gids.fcron;
-    };
+  {
+    source = pkgs.writeText "fcron.${target}" (concatStringsSep "\n" users);
+    mode = "644";
+    gid = config.ids.gids.fcron;
+  };
 
 in
 
@@ -86,33 +86,33 @@ in
 
     services.fcron.systab = systemCronJobs;
 
-    environment.etc =
-      [ (allowdeny "allow" (cfg.allow))
-        (allowdeny "deny" cfg.deny)
-        # see man 5 fcron.conf
-        { source =
-            let
-              isSendmailWrapped =
-                lib.hasAttr "sendmail" config.security.wrappers;
+    environment.etc = {
+      "fcron.allow" = allowdeny "allow" cfg.allow;
+      "fcron.deny" = allowdeny "deny" cfg.deny;
+      # see man 5 fcron.conf
+      "fcron.conf" = {
+        source =
+          let
+            isSendmailWrapped =
+              lib.hasAttr "sendmail" config.security.wrappers;
               sendmailPath =
                 if isSendmailWrapped then "/run/wrappers/bin/sendmail"
                 else "${config.system.path}/bin/sendmail";
-            in
-            pkgs.writeText "fcron.conf" ''
-              fcrontabs   =       /var/spool/fcron
-              pidfile     =       /run/fcron.pid
-              fifofile    =       /run/fcron.fifo
-              fcronallow  =       /etc/fcron.allow
-              fcrondeny   =       /etc/fcron.deny
-              shell       =       /bin/sh
-              sendmail    =       ${sendmailPath}
-              editor      =       ${pkgs.vim}/bin/vim
-            '';
-          target = "fcron.conf";
+          in
+          pkgs.writeText "fcron.conf" ''
+            fcrontabs   =       /var/spool/fcron
+            pidfile     =       /run/fcron.pid
+            fifofile    =       /run/fcron.fifo
+            fcronallow  =       /etc/fcron.allow
+            fcrondeny   =       /etc/fcron.deny
+            shell       =       /bin/sh
+            sendmail    =       ${sendmailPath}
+            editor      =       ${pkgs.vim}/bin/vim
+          '';
           gid = config.ids.gids.fcron;
           mode = "0644";
-        }
-      ];
+      };
+    };
 
     environment.systemPackages = [ pkgs.fcron ];
     users.users.fcron = {
