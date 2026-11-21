From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nixos/movim: make daemon URL default so can be overridden
Date: Sat, 21 Nov 2026 05:45:45 +0000
Message-ID: <591174.patch.7cd4fe2119f1@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/7cd4fe2119f1a15556e88989076c79adf9abd5ca
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054545.AoxUmJehGAeyVMducggIqSWgnoWsmCrFPcIF0jgb9Hg@z>

Use by default we provide scheme-less, but this has value to be
overidden
---
 nixos/modules/services/web-apps/movim.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 08a574b337d7..f8f72c420015 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -612,7 +612,7 @@ in
 
         settings = mkMerge [
           {
-            DAEMON_URL = "//${cfg.domain}";
+            DAEMON_URL = mkDefault "//${cfg.domain}";
             DAEMON_PORT = cfg.port;
             DAEMON_INTERFACE = "127.0.0.1";
             DAEMON_DEBUG = cfg.debug;
