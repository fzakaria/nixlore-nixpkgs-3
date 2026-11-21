From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] nixos/movim: a few more afters on systemd units
Date: Sat, 21 Nov 2026 05:45:50 +0000
Message-ID: <591174.patch.a65f50f47db7@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/a65f50f47db79a6152b1e670975b53ef9d511378
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f7c3f618aa76..1fb8e7aae4d5 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -941,7 +941,11 @@ in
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
@@ -958,6 +962,8 @@ in
         ++ lib.optional cfg.database.createLocally dbUnit
         ++ lib.optional (webServerService != null) webServerService;
         after = [
+          "network.target"
+          "local-fs.target"
           "movim-data-setup.service"
           "${phpExecutionUnit}.service"
         ]
