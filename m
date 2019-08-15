From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: selfoss does not work out of the box
Date: Thu, 15 Aug 2019 07:57:49 +0000
Message-ID: <66667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66667
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Simply enabling this service results in this output:

```text
$ sudo nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
reloading user units for username...
setting up tmpfiles
warning: the following units failed: phpfpm-selfoss_pool.service, selfoss-config.service, selfoss-update.service

● selfoss-config.service
   Loaded: loaded (/nix/store/rnpmg7ikpn728ysd6qrv8jzgxda2lnnc-unit-selfoss-config.service/selfoss-config.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-08-15 19:51:40 NZST; 214ms ago
  Process: 17716 ExecStart=/nix/store/116ilrrq43nm6hbh7nh2kxcsby9s2z7j-unit-script-selfoss-config-start (code=exited, status=1/FAILURE)
 Main PID: 17716 (code=exited, status=1/FAILURE)

Aug 15 19:51:40 hostname systemd[1]: Starting selfoss-config.service...
Aug 15 19:51:40 hostname 116ilrrq43nm6hbh7nh2kxcsby9s2z7j-unit-script-selfoss-config-start[17716]: chown: invalid user: ‘nginx’
Aug 15 19:51:40 hostname systemd[1]: selfoss-config.service: Main process exited, code=exited, status=1/FAILURE
Aug 15 19:51:40 hostname systemd[1]: selfoss-config.service: Failed with result 'exit-code'.
Aug 15 19:51:40 hostname systemd[1]: Failed to start selfoss-config.service.

● phpfpm-selfoss_pool.service - PHP FastCGI Process Manager service for pool selfoss_pool
   Loaded: loaded (/nix/store/n6l38ryqq0d3p3gc5r1rp66vi3gd8n5b-unit-phpfpm-selfoss_pool.service/phpfpm-selfoss_pool.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-08-15 19:51:40 NZST; 30ms ago
  Process: 17742 ExecStart=/nix/store/fcrp4q03a0262c2dlss875bb2jxcciab-php-7.2.20/bin/php-fpm -y /nix/store/r2df9wzg15k7jic51nzjvblx1nyk7df9-phpfpm-selfoss_pool.conf -c /nix/store/yj826b3fhs6fhqbgs429xjgn91zvm63k-php.ini (code=exited, status=78)
  Process: 17717 ExecStartPre=/nix/store/8kpw5igyg1qcnrvf28lvswax8ki4myp4-unit-script-phpfpm-selfoss_pool-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 17742 (code=exited, status=78)

Aug 15 19:51:40 hostname systemd[1]: Starting PHP FastCGI Process Manager service for pool selfoss_pool...
Aug 15 19:51:40 hostname php-fpm[17742]: [ERROR] [pool selfoss_pool] cannot get uid for user 'nginx'
Aug 15 19:51:40 hostname php-fpm[17742]: [ERROR] [pool selfoss_pool] cannot get uid for user 'nginx'
Aug 15 19:51:40 hostname php-fpm[17742]: [ERROR] FPM initialization failed
Aug 15 19:51:40 hostname php-fpm[17742]: [ERROR] FPM initialization failed
Aug 15 19:51:40 hostname systemd[1]: phpfpm-selfoss_pool.service: Main process exited, code=exited, status=78/CONFIG
Aug 15 19:51:40 hostname systemd[1]: phpfpm-selfoss_pool.service: Failed with result 'exit-code'.
Aug 15 19:51:40 hostname systemd[1]: Failed to start PHP FastCGI Process Manager service for pool selfoss_pool.

● selfoss-update.service
   Loaded: loaded (/nix/store/y799hv19wjarj8m478pcp2vd0zx5j7cx-unit-selfoss-update.service/selfoss-update.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Thu 2019-08-15 19:51:40 NZST; 236ms ago
  Process: 17740 ExecStart=/nix/store/fcrp4q03a0262c2dlss875bb2jxcciab-php-7.2.20/bin/php /var/lib/selfoss/cliupdate.php (code=exited, status=217/USER)
 Main PID: 17740 (code=exited, status=217/USER)

Aug 15 19:51:40 hostname systemd[1]: Started selfoss-update.service.
Aug 15 19:51:40 hostname systemd[17740]: selfoss-update.service: Failed to determine user credentials: No such process
Aug 15 19:51:40 hostname systemd[17740]: selfoss-update.service: Failed at step USER spawning /nix/store/fcrp4q03a0262c2dlss875bb2jxcciab-php-7.2.20/bin/php: No such process
Aug 15 19:51:40 hostname systemd[1]: selfoss-update.service: Main process exited, code=exited, status=217/USER
Aug 15 19:51:40 hostname systemd[1]: selfoss-update.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

It expects the nginx user to already exist, which it doesn't.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.selfoss.enable = true;`
2. Run `sudo nixos-rebuild switch`

**Expected behavior**
This should bring up a fully working selfoss service.

**Metadata**

```
$ nix run nixpkgs.nix-info --command nix-info --markdown | sed "s/$USER/username/" # package metadata 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.63, NixOS, 19.03.173210.b978a94c8f9 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(username): `""`
 - channels(root): `"nixos-19.03.173210.b978a94c8f9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66667
