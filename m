From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/movim: make daemon settings default so they can be overridden
Date: Sat, 21 Nov 2026 05:45:45 +0000
Message-ID: <591174.patch.7348648a21e3@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/7348648a21e3b8da4e8c0ae49764de04ce800791
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 08a574b337d7..c637cc2aab97 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -612,11 +612,11 @@ in
 
         settings = mkMerge [
           {
-            DAEMON_URL = "//${cfg.domain}";
-            DAEMON_PORT = cfg.port;
-            DAEMON_INTERFACE = "127.0.0.1";
-            DAEMON_DEBUG = cfg.debug;
-            DAEMON_VERBOSE = cfg.verbose;
+            DAEMON_URL = mkDefault "//${cfg.domain}";
+            DAEMON_PORT = mkDefault cfg.port;
+            DAEMON_INTERFACE = mkDefault "127.0.0.1";
+            DAEMON_DEBUG = mkDefault cfg.debug;
+            DAEMON_VERBOSE = mkDefault cfg.verbose;
           }
           (mkIf cfg.database.createLocally {
             DB_DRIVER =
