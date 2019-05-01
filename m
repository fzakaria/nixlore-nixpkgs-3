From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/cron: force restart when the declarative crontab has changed
Date: Wed, 01 May 2019 15:47:20 +0000
Message-ID: <60650.patch.53bf46e972a9@nixpkgs.nixlore.dev>
In-Reply-To: <60650@nixpkgs.nixlore.dev>
References: <60650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60650/commits/53bf46e972a9e80393a130a6a1debaaa97a86bc1
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/scheduling/cron.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index 3bc31832946b..fa7563ac680f 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -122,7 +122,7 @@ in
               fi
             '';
 
-          restartTriggers = [ config.time.timeZone ];
+          restartTriggers = [ config.time.timeZone config.environment.etc.crontab.source ];
           serviceConfig.ExecStart = "${cronNixosPkg}/bin/cron -n";
         };
 
