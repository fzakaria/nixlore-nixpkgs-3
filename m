From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Tue, 24 Apr 2018 09:40:05 +0000
Message-ID: <39358.rc183666793@nixpkgs.nixlore.dev>
In-Reply-To: <39358.patch.ae8679f82000@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.patch.ae8679f82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r183666793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      preStart = ''
> +        ${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}
> +        mkdir -p ${cfg.ocspStaplingDir}
> +        chown -R hitch:hitch ${cfg.ocspStaplingDir}
> +      '';
> +      postStop = ''
> +        rm -rf ${cfg.ocspStaplingDir}
> +      '';

I simplified the module a bit by making use of systemd's RuntimeDirectory.
What do you think?

```diff
diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
index 54663082be1..87ee69aa7cd 100644
--- a/nixos/modules/services/web-servers/hitch/default.nix
+++ b/nixos/modules/services/web-servers/hitch/default.nix
@@ -6,7 +6,7 @@ let
     ("frontend = \"${cfg.frontend}\"")
     (concatMapStrings (s: "pem-file = \"${s}\"\n") cfg.pem-files)
     ("ciphers = \"${cfg.ciphers}\"")
-    ("ocsp-dir = \"${cfg.ocspStaplingDir}\"")
+    ("ocsp-dir = \"/run/hitch/ocsp-cache\"")
     "user = \"${cfg.user}\""
     "group = \"${cfg.group}\""
     cfg.extraConfig
@@ -22,7 +22,7 @@ with lib;
         type = types.str;
         description = ''
           The host and port Hitch connects to when receiving
-          a connection
+          a connection in the form [HOST]:PORT
         '';
       };
 
@@ -36,8 +36,8 @@ with lib;
         type = types.either types.str (types.listOf types.str);
         default = "[127.0.0.1]:443";
         description = ''
-          This specifies the port and interface (the listen endpoint) that Hitch
-          binds to when listening for connections. In the form [HOST]:PORT[+CERT]
+          This specifies the port and interface of the listen endpoint in the
+          form [HOST]:PORT[+CERT].
         '';
       };
 
@@ -47,12 +47,6 @@ with lib;
         description = "PEM files to use";
       };
 
-      ocspStaplingDir = mkOption {
-        type = types.path;
-        default = "/var/run/hitch/ocsp-cache";
-        description = "The location of the OCSP Stapling cache";
-      };
-
       user = mkOption {
         type = types.str;
         default = "hitch";
@@ -80,16 +74,10 @@ with lib;
       description = "Hitch";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
-      preStart = ''
-        ${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}
-        mkdir -p ${cfg.ocspStaplingDir}
-        chown -R hitch:hitch ${cfg.ocspStaplingDir}
-      '';
-      postStop = ''
-        rm -rf ${cfg.ocspStaplingDir}
-      '';
       serviceConfig = {
+        RuntimeDirectory = [ "hitch/ocsp-cache" ];
         Type = "forking";
+        ExecStartPre = "${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}";
         ExecStart = "${pkgs.hitch}/sbin/hitch --daemon --config ${hitchConfig}";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         Restart = "always";
@@ -100,10 +88,7 @@ with lib;
 
     environment.systemPackages = [ pkgs.hitch ];
 
-    users.extraUsers.hitch = {
-      group = "hitch";
-    };
-
+    users.extraUsers.hitch.group = "hitch";
     users.extraGroups.hitch = {};
   };
 }
```

Why do you delete ocsp directory on service stop? This is different from what upstream does.
