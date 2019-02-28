From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: do not run anything as root
Date: Thu, 28 Feb 2019 12:45:16 +0000
Message-ID: <56304.c468259411@nixpkgs.nixlore.dev>
In-Reply-To: <56304@nixpkgs.nixlore.dev>
References: <56304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56304#issuecomment-468259411
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in the limesurvey module, the rule does not work systemd.tmpfiles.rules. How can I fix it?
```
diff --git a/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix b/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix
index 5c387700a5d..016bb0db57c 100644
--- a/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/limesurvey.nix
@@ -177,12 +177,13 @@ in rec {
     };
   };
 
+  systemd.tmpfiles.rules = [
+    "d '${config.dataDir}' 0750 ${serverInfo.serverConfig.user} ${serverInfo.serverConfig.group} - -"
+  ];
+
   startupScript = pkgs.writeScript "limesurvey_startup.sh" ''
```
Maybe in the Add option enableRootlessMode = false; ? 
If you do not need a submodule, turn on enableRootlessMode = true;
