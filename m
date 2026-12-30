From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/movim: make daemon URL default so can be overridden
Date: Wed, 30 Dec 2026 04:41:03 +0000
Message-ID: <609278.patch.5e2ddb62d8dc@nixpkgs.nixlore.dev>
In-Reply-To: <609278@nixpkgs.nixlore.dev>
References: <609278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609278/commits/5e2ddb62d8dc0d81ee2e51094d8a11c5d6e860d9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use by default we provide schemeless, but this has value to be
overidden by users
---
 nixos/modules/services/web-apps/movim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index f7dc06377c05..e3a24f931fe8 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -611,7 +611,7 @@ in
       movim = {
         settings = mkMerge [
           {
-            DAEMON_URL = "//${cfg.domain}";
+            DAEMON_URL = mkDefault "//${cfg.domain}";
             DAEMON_PORT = cfg.port;
             DAEMON_INTERFACE = "127.0.0.1";
             DAEMON_DEBUG = cfg.debug;
