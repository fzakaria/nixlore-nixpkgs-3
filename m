From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dovecot service doesn't start on reboot
Date: Mon, 19 Jan 2015 00:24:44 +0000
Message-ID: <5830.c70434001@nixpkgs.nixlore.dev>
In-Reply-To: <5830@nixpkgs.nixlore.dev>
References: <5830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5830#issuecomment-70434001
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following patch worked for me:

```
[root@mail:~/nixpkgs]# git diff
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index e4daf64..b7d1e5d 100644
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
@@ -159,7 +160,12 @@ in
             ${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} /var/run/dovecot2
           '';

-        exec = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
+        serviceConfig = {
+          ExecStart = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
+          Restart = "always";
+          RestartSec = "5s";
+        };
+
       };

     environment.systemPackages = [ pkgs.dovecot ];
```

Note, that the above patch applied onto https://github.com/arno01/nixpkgs/commit/49450c633e5b646fdd775ff8190193a1a2f3777c

So would it be good enough for the pull request?

**Upd1**: actually `Restart` was already set to `always` (was derived from legacy jobs.dovecot2  [ jobs.\* are legacy => http://nixos.org/nixos/manual/ch-options.html#opt-jobs ] ), however `RestartSec` wasn't.. and by default it equals to `100ms` , => I've found it generated A LOT of messages as it was trying to "rapidly" restart every `100ms` until the network was ready :P  possibly it was even killed eventually... So I think it would be a good idea to pull this to master.
