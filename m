From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: reload instead of restart
Date: Sat, 13 Oct 2018 22:53:46 +0000
Message-ID: <24476.c429581900@nixpkgs.nixlore.dev>
In-Reply-To: <24476@nixpkgs.nixlore.dev>
References: <24476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24476#issuecomment-429581900
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz 

> killing nginx makes rebuilds fail.

I can't confirm this, what error did you get? It seems to work for me.

I tested this PR and it works well, I suggest these changes though:

```diff
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 2c2757747ec..bb5d29a005f 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -618,25 +618,23 @@ in
         ${cfg.package}/bin/nginx -t -c ${configFile} -p ${cfg.stateDir}
 
         # Check if the package changed
-        if [[ `readlink /run/nginx/package` != ${cfg.package} ]]; then
+        if [[ $(readlink /run/nginx/package) != ${cfg.package} ]]; then
           # If it changed, we need to restart nginx. So we kill nginx
           # gracefully. We can't send a restart to systemd while in the
           # reload script. Nginx will be restarted by systemd automatically.
+          echo "Nginx package changed, gracefully quitting so systemd can restart it"
           ${pkgs.coreutils}/bin/kill -QUIT $MAINPID
-          exit 0
+        else
+          # We only need to change the configuration, so update it and reload nginx
+          echo "Restart not needed, only reloading"
+          ln -sf ${configFile} /run/nginx/config
+          ${pkgs.coreutils}/bin/kill -HUP $MAINPID
         fi
-
-        # We only need to change the configuration, so update it and reload nginx
-        ln -sf ${configFile} /run/nginx/config
-        ${pkgs.coreutils}/bin/kill -HUP $MAINPID
       '';
-      restartTriggers = [ configFile ];
       reloadIfChanged = true;
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/nginx -c /run/nginx/config -p ${cfg.stateDir}";
         Restart = "always";
-        RestartSec = "1s";
-        StartLimitInterval = "1min";
         RuntimeDirectory = "nginx";
       };
     };
```

restartTriggers isn't needed, because the reload script already contains the config file so it will automatically be a restart trigger.

Default RestartSec is 100ms, default StartLimitIntervalSec is 10sec, those seem good. Sidenote: I'm not sure why it's `StartLimitInterval` all over nixpkgs, when the setting is really called `StartLimitIntervalSec`, are we sure those settings apply?

Interestingly, nginx also supports exchanging the executable without downtime, but that would be a bit harder to implement, see https://www.nginx.com/resources/wiki/start/topics/tutorials/commandline/, out of scope for this PR imo
