From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Mesos: systemd Restart=on-failure
Date: Tue, 26 Aug 2014 19:03:53 +0000
Message-ID: <3802.patch.6cb15f4d1fcc@nixpkgs.nixlore.dev>
In-Reply-To: <3802@nixpkgs.nixlore.dev>
References: <3802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3802/commits/6cb15f4d1fcc8883ec8322b16e00c34879d1cf61
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mesos-master.nix | 2 +-
 nixos/modules/services/misc/mesos-slave.nix  | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/mesos-master.nix b/nixos/modules/services/misc/mesos-master.nix
index e87e5b1e61d3..0820938027a2 100644
--- a/nixos/modules/services/misc/mesos-master.nix
+++ b/nixos/modules/services/misc/mesos-master.nix
@@ -91,7 +91,7 @@ in {
 	    --logging_level=${cfg.logLevel} \
 	    ${toString cfg.extraCmdLineOptions}
 	'';
-	PermissionsStartOnly = true;
+        Restart = "on-failure";
       };
       preStart = ''
 	mkdir -m 0700 -p ${cfg.workDir}
diff --git a/nixos/modules/services/misc/mesos-slave.nix b/nixos/modules/services/misc/mesos-slave.nix
index e9a898167161..0b655798e2b9 100644
--- a/nixos/modules/services/misc/mesos-slave.nix
+++ b/nixos/modules/services/misc/mesos-slave.nix
@@ -82,7 +82,7 @@ in {
 	    --logging_level=${cfg.logLevel} \
 	    ${toString cfg.extraCmdLineOptions}
 	'';
-	PermissionsStartOnly = true;
+	Restart = "on-failure";
       };
       preStart = ''
 	mkdir -m 0700 -p ${cfg.workDir}
@@ -90,4 +90,4 @@ in {
     };
   };
   
-}
\ No newline at end of file
+}
