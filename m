From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Mon, 19 Jan 2015 08:40:13 +0000
Message-ID: <5830.c70460658@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70460658
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman, @7c6f434c absolutely `on-failure` and with the start limit interval/timeout, I had both options in mind, but was in hurry to draw this quick fix.

So here is updated patch for the dovecot.nix

```
[root@mail:~/nixpkgs]# git diff
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index e4daf64..dbbe97b 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -148,10 +148,11 @@ in
         gid = config.ids.gids.dovecot2;
       };

-    jobs.dovecot2 =
+    systemd.services.dovecot2 =
       { description = "Dovecot IMAP/POP3 server";

-        startOn = "started networking";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];

         preStart =
           ''
@@ -159,7 +160,13 @@ in
             ${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} /var/run/dovecot2
           '';

-        exec = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
+        serviceConfig = {
+          ExecStart = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
+          Restart = "on-failure";
+          RestartSec = "10s";
+          StartLimitInterval = "1min";
+        };
+
       };

     environment.systemPackages = [ pkgs.dovecot ];
```

The timeout values can be discussed. I was thinking between 1 or 5 mins.

@lethalman  one question, as you mentioned `>Since it's overridable easily by the user`,  did you mean that there is another way I can specify `serviceConfig.` values to any service I want via `/etc/nixos/configuration.nix` ?
