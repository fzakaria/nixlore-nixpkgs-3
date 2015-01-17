From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Release 14.12 - adding configFile option for the dovecot so that absolute path could be used
Date: Sat, 17 Jan 2015 11:00:07 +0000
Message-ID: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Config file used for the whole dovecot configuration.
### Example usage

```
$ cat /etc/nixos/dovecot-config.nix
services.dovecot2.enable = true;

# all settings are useless if the configFile is specified like so
services.dovecot2.configFile = "/etc/dovecot/dovecot2.conf";
```
### Reason

Absolute path is required when one has such postfix configuration where he/she needs to specify tha actual (real) path to active dovecot config as below.

Before this patch is applied, the dovecot is running in such way: `/nix/store/hashAAA-dovecot-2.1.17/sbin/dovecot -F -c /nix/store/hashBBB-dovecot2.conf`   ; and postfix can't be aware of the value of "hashBBB" via `services.postfix.extraConfig = '' ... '';`   ;  (only it can be aware of "hashAAA" with `${pkgs.dovecot}` parameter)

```
$ cat /etc/nixos/postfix-config.nix
  services.postfix.extraMasterConf =
''
dovecot   unix  -       n       n       -       -       pipe
  flags=DRhu user=vmail:vmail argv=${pkgs.dovecot}/libexec/dovecot/deliver -c /etc/dovecot/dovecot2.conf
  -f ''${sender} -d ''${recipient}
```
### Patch

```
[root@mail:~]# diff -u nixpkgs/nixos/modules/services/mail/dovecot.nix.orig nixpkgs/nixos/modules/services/mail/dovecot.nix
--- nixpkgs/nixos/modules/services/mail/dovecot.nix.orig    2015-01-17 08:49:24.894834703 +0100
+++ nixpkgs/nixos/modules/services/mail/dovecot.nix 2015-01-17 08:58:09.160141108 +0100
@@ -45,8 +45,6 @@
       pop3_uidl_format = %08Xv%08Xu
     '' + cfg.extraConfig;

-  confFile = pkgs.writeText "dovecot.conf" dovecotConf;
-
 in

 {
@@ -88,6 +86,12 @@
         description = "Additional entries to put verbatim into Dovecot's config file.";
       };

+      configFile = mkOption {
+        default = null;
+        description = "Config file used for the whole dovecot configuration.";
+        apply = v: if v != null then v else pkgs.writeText "dovecot.conf" dovecotConf;
+      };
+
       mailLocation = mkOption {
         default = "maildir:/var/spool/mail/%u"; /* Same as inbox, as postfix */
         example = "maildir:~/mail:INBOX=/var/spool/mail/%u";
@@ -155,7 +159,7 @@
             ${pkgs.coreutils}/bin/chown -R ${cfg.user}:${cfg.group} /var/run/dovecot2
           '';

-        exec = "${pkgs.dovecot}/sbin/dovecot -F -c ${confFile}";
+        exec = "${pkgs.dovecot}/sbin/dovecot -F -c ${cfg.configFile}";
       };

     environment.systemPackages = [ pkgs.dovecot ];

```
#### Credits

Thanks to Lethalman from #nixos IRC :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5812
base-commit: 916430748cb2c93ec3f974d5d5d6f395de8fbf85
