From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] taskserver: Create user and group
Date: Sat, 09 May 2015 06:16:46 +0000
Message-ID: <7771.patch.768930b579db@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771/commits/768930b579dbccd2f75d28802b37e508a7196924
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/taskserver.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index 2a9cbe37ce16..2cea4d543c40 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -188,6 +188,17 @@ in {
 
     environment.systemPackages = [ pkgs.taskserver ];
 
+    users.extraUsers = singleton
+      { name = cfg.user;
+        group = cfg.group;
+        uid = config.ids.uids.taskserver;
+      };
+
+    users.extraGroups = singleton
+      { name = cfg.group;
+        gid = config.ids.gids.taskserver;
+      };
+
     systemd.services.taskserver = {
       description = "taskserver Service.";
       path = [ pkgs.taskserver ];
