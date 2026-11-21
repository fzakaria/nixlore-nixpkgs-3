From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] nixos/movim: a few more systemd unit cleanups
Date: Sat, 21 Nov 2026 05:45:51 +0000
Message-ID: <591174.patch.939b2c739f0d@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/939b2c739f0d94d4b3f6d07205cf7c0bb9cd0c77
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054551.lt4J97kO-s0HplL-zpgBMfY0E0z_UdN9SqlTTzlxl_8@z>

---
 nixos/modules/services/web-apps/movim.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 4df57d48e506..454a8a3bbd27 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -942,12 +942,17 @@ in
         before = [ "movim.service" ] ++ lib.optional (webServerService != null) webServerService;
         wants = [ "network.target" ];
         requires = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbUnit;
-        after = [ "movim-data-setup.service" ] ++ lib.optional cfg.database.createLocally dbUnit;
+        after = [
+          "network.target"
+          "movim-data-setup.service"
+        ]
+        ++ lib.optional cfg.database.createLocally dbUnit;
       };
 
       services.movim = {
         description = "Movim daemon";
-        wantedBy = [ "multi-user.target" ];
+        wantedBy = [ "multi-user.target" ] ++ lib.optional (webServerService != null) webServerService;
+        before = lib.optional (webServerService != null) webServerService;
         wants = [
           "network.target"
           "local-fs.target"
@@ -956,14 +961,14 @@ in
           "movim-data-setup.service"
           "${phpExecutionUnit}.service"
         ]
-        ++ lib.optional cfg.database.createLocally dbUnit
-        ++ lib.optional (webServerService != null) webServerService;
+        ++ lib.optional cfg.database.createLocally dbUnit;
         after = [
+          "network.target"
+          "local-fs.target"
           "movim-data-setup.service"
           "${phpExecutionUnit}.service"
         ]
-        ++ lib.optional cfg.database.createLocally dbUnit
-        ++ lib.optional (webServerService != null) webServerService;
+        ++ lib.optional cfg.database.createLocally dbUnit;
         environment = {
           WS_PORT = toString cfg.port;
         };
@@ -972,6 +977,8 @@ in
           User = cfg.user;
           Group = cfg.group;
           WorkingDirectory = "${cfg.finalPackage}/share/php/movim";
+          Restart = "on-failure";
+          RestartSec = 5;
           ExecStart = "${lib.getExe cfg.finalPackage} start";
         };
       };
