From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Updated per review comments
Date: Sat, 24 Feb 2018 05:29:25 +0000
Message-ID: <35443.patch.a7ac4fd9c1e0@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443/commits/a7ac4fd9c1e0504a1a4945708bf0e82e46bc82ea
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add javaOpts to systemd service definition
* remove syslog defaults
---
 nixos/modules/services/web-servers/tomcat.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index 9b57ed289311..aa94e0e976c9 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -75,13 +75,13 @@ in
       };
 
       javaOpts = mkOption {
-        type = types.str;
+        type = types.either (types.listOf types.str) types.str;
         default = "";
         description = "Parameters to pass to the Java Virtual Machine which spawns Apache Tomcat";
       };
 
       catalinaOpts = mkOption {
-        type = types.str;
+        type = types.either (types.listOf types.str) types.str;
         default = "";
         description = "Parameters to pass to the Java Virtual Machine which spawns the Catalina servlet container";
       };
@@ -358,10 +358,9 @@ in
         Environment=[
           "CATALINA_BASE=${cfg.baseDir}"
           "CATALINA_PID=/run/tomcat/tomcat.pid"
-          "JAVA_HOME=${cfg.jdk}"
-          "CATALINA_OPTS=${cfg.catalinaOpts}"
-          "ERRFILE=SYSLOG"
-          "OUTFILE=SYSLOG"
+          "JAVA_HOME='${cfg.jdk}'"
+          "JAVA_OPTS='${builtins.toString cfg.javaOpts}'"
+          "CATALINA_OPTS='${builtins.toString cfg.catalinaOpts}'"
         ] ++ cfg.extraEnvironment;
         ExecStart = "${tomcat}/bin/startup.sh";
         ExecStop = "${tomcat}/bin/shutdown.sh";
