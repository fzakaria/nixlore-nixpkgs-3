From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Change extraEnvironment, fix example typo
Date: Sat, 24 Feb 2018 05:29:24 +0000
Message-ID: <35443.patch.581cbdfb9a26@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443/commits/581cbdfb9a26c1c8b9421cea3549d86d09b50c75
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/tomcat.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 2f86b660d2fa..9b57ed289311 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -52,7 +52,7 @@ in
       extraEnvironment = mkOption {
         type = types.listOf types.str;
         default = [];
-        example = [ "ENIVRONMENT=production" "ZONE=us-north-0" ];
+        example = [ "ENVIRONMENT=production" ];
         description = "Environment Variables to pass to the tomcat service";
       };
 
@@ -362,7 +362,7 @@ in
           "CATALINA_OPTS=${cfg.catalinaOpts}"
           "ERRFILE=SYSLOG"
           "OUTFILE=SYSLOG"
-        ] ++ extraEnvironment;
+        ] ++ cfg.extraEnvironment;
         ExecStart = "${tomcat}/bin/startup.sh";
         ExecStop = "${tomcat}/bin/shutdown.sh";
       };
