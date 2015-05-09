From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] taskserver: Create home directory
Date: Sat, 09 May 2015 06:16:48 +0000
Message-ID: <7771.patch.73617c95f08e@nixpkgs.nixlore.dev>
In-Reply-To: <7771@nixpkgs.nixlore.dev>
References: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771/commits/73617c95f08ef86c4e5f36d2815498a597ed6132
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                 |  2 +-
 nixos/modules/services/misc/taskserver.nix | 13 ++++---------
 2 files changed, 5 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 325131303ad0..94c1bc651ea4 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -253,7 +253,7 @@
       pdnsd = 229;
       octoprint = 230;
       avahi-autoipd = 231;
-      #taskserver = 232; # unused
+      taskserver = 232; # unused
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
diff --git a/nixos/modules/services/misc/taskserver.nix b/nixos/modules/services/misc/taskserver.nix
index 665b5ef6b215..ed78c466816d 100644
--- a/nixos/modules/services/misc/taskserver.nix
+++ b/nixos/modules/services/misc/taskserver.nix
@@ -22,7 +22,7 @@ in {
       };
 
       dataDir = mkOption {
-        default = "/var/lib/taskserver/data/";
+        default = "/var/lib/taskserver/";
         description = "Data directory for taskserver.";
         type = types.path;
       };
@@ -191,6 +191,8 @@ in {
     users.extraUsers = singleton
       { name = cfg.user;
         group = cfg.group;
+        createHome = true;
+        home = cfg.dataDir;
         uid = config.ids.uids.taskserver;
       };
 
@@ -206,14 +208,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      preStart = ''
-        mkdir -p ${cfg.dataDir}
-        chown ${cfg.user}:${cfg.group} "${cfg.dataDir}"
-      '';
-
-      environment = {
-        TASKDDATA = "${cfg.dataDir}";
-      };
+      environment = { TASKDDATA = "${cfg.dataDir}"; };
 
       serviceConfig = {
         ExecStart = "${pkgs.taskserver}/bin/taskdctl start";
