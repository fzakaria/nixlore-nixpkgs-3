From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swap not taken into account during a nixos-rebuild switch
Date: Tue, 20 Mar 2018 07:57:25 +0000
Message-ID: <37417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37417
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nixpkgs doesn't like to have both the label and the device set  for a swap :'(

I though that writing
```
  swapDevices = [{
    label = "dartagnan";
    device = "/dev/fucking_swap";
    size = 8024; # in MB
  } ];

```
would create and label the swap but it ends up with this trace

```
sudo nixos-rebuild  -I nixpkgs=$HOME/nixpkgs switch                                                                                                                                                                                                             ~
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:263:5:
while evaluating 'foldr' at /home/teto/nixpkgs/lib/lists.nix:34:20, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:134:12:
while evaluating 'fold'' at /home/teto/nixpkgs/lib/lists.nix:37:15, called from /home/teto/nixpkgs/lib/lists.nix:41:8:
while evaluating 'showWarnings' at /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:100:18, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:107:16:
while evaluating 'foldr' at /home/teto/nixpkgs/lib/lists.nix:34:20, called from /home/teto/nixpkgs/nixos/modules/system/activation/top-level.nix:100:23:
while evaluating 'fold'' at /home/teto/nixpkgs/lib/lists.nix:37:15, called from /home/teto/nixpkgs/lib/lists.nix:41:8:
while evaluating the attribute 'warnings' at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:75:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/teto/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `warnings':
while evaluating the attribute 'isDefined' at /home/teto/nixpkgs/lib/modules.nix:344:5:
while evaluating 'filterOverrides' at /home/teto/nixpkgs/lib/modules.nix:419:21, called from /home/teto/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/teto/nixpkgs/lib/modules.nix:386:25, called from /home/teto/nixpkgs/lib/modules.nix:324:62:
while evaluating the attribute 'value' at /home/teto/nixpkgs/lib/modules.nix:216:48:
while evaluating the attribute 'config.warnings' at /home/teto/nixpkgs/nixos/modules/system/boot/systemd.nix:702:5:
while evaluating 'mapAttrsToList' at /home/teto/nixpkgs/lib/attrsets.nix:223:23, called from /home/teto/nixpkgs/nixos/modules/system/boot/systemd.nix:702:29:
while evaluating the attribute 'services' at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:75:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/teto/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `systemd.services':
while evaluating the attribute 'isDefined' at /home/teto/nixpkgs/lib/modules.nix:344:5:
while evaluating 'filterOverrides' at /home/teto/nixpkgs/lib/modules.nix:419:21, called from /home/teto/nixpkgs/lib/modules.nix:328:18:
while evaluating 'concatMap' at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:425:8:
while evaluating 'concatMap' at /home/teto/nixpkgs/lib/lists.nix:102:18, called from /home/teto/nixpkgs/lib/modules.nix:323:17:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:323:28, called from undefined position:
while evaluating 'dischargeProperties' at /home/teto/nixpkgs/lib/modules.nix:386:25, called from /home/teto/nixpkgs/lib/modules.nix:324:62:
while evaluating 'dischargeProperties' at /home/teto/nixpkgs/lib/modules.nix:386:25, called from /home/teto/nixpkgs/lib/modules.nix:392:11:
while evaluating the attribute 'content' at /home/teto/nixpkgs/lib/modules.nix:467:14:
while evaluating the attribute 'services' at /home/teto/nixpkgs/nixos/modules/config/swap.nix:176:5:
while evaluating 'createSwapDevice' at /home/teto/nixpkgs/nixos/modules/config/swap.nix:179:28, called from undefined position:
while evaluating the attribute 'device' at /home/teto/nixpkgs/lib/attrsets.nix:199:44:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:75:45, called from /home/teto/nixpkgs/lib/attrsets.nix:199:52:
while evaluating the attribute 'value' at /home/teto/nixpkgs/lib/modules.nix:312:9:
while evaluating the option `swapDevices.[definition 1-entry 1].device':
while evaluating the attribute 'mergedValue' at /home/teto/nixpkgs/lib/modules.nix:339:5:
while evaluating anonymous function at /home/teto/nixpkgs/lib/modules.nix:339:32, called from /home/teto/nixpkgs/lib/modules.nix:339:19:
while evaluating 'mergeOneOption' at /home/teto/nixpkgs/lib/options.nix:62:25, called from /home/teto/nixpkgs/lib/modules.nix:342:8:
The unique option `swapDevices.[definition 1-entry 1].device' is defined multiple times, in `/home/teto/dotfiles/nixpkgs/configuration.nix' and `/home/teto/nixpkgs/nixos/modules/config/swap.nix'.
```
If I remove the label part then the rebuild succeeds, maybe an assert would be more informative there. The next problem is that the swap is not taken into account . It doesn't appear in /etc/mtab.  I ran` journalctl -xe ` but have difficulties pinpointing the problem.
```
...skipping...
mars 20 16:44:59 jedha systemd[1]: Dependency failed for /dev/fucking_swap.
-- Subject: L'unité (unit) dev-fucking_swap.swap a échoué
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- L'unité (unit) dev-fucking_swap.swap a échoué, avec le résultat RESULT.
mars 20 16:44:59 jedha systemd[1]: Dependency failed for Swap.
-- Subject: L'unité (unit) swap.target a échoué
-- Defined-By: systemd
-- Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
-- 
-- L'unité (unit) swap.target a échoué, avec le résultat RESULT.
mars 20 16:44:59 jedha systemd[1]: swap.target: Job swap.target/start failed with result 'dependency'.
mars 20 16:44:59 jedha systemd[1]: dev-fucking_swap.swap: Job dev-fucking_swap.swap/start failed with result 'dependency'.
mars 20 16:44:59 jedha systemd[1]: dev-fucking_swap.device: Job dev-fucking_swap.device/start failed with result 'timeout'.
mars 20 16:45:00 jedha nixos[10202]: switching to system configuration /nix/store/3fdxkvzc6fl5cg48sqw8ir70yrd41bla-nixos-system-jedha-18.03.git.33de64e failed (status 4)
mars 20 16:45:00 jedha sudo[6427]: pam_unix(sudo:session): session closed for user root
mars 20 16:45:30 jedha systemd[1]: Unmounting EFI System Partition Automount...
```

I will try to rebout to see if it's taken into account.


## Technical details

I run nixos cc4677c36ee8d880e881459ad114fd2224b3ac1c (channels/nixos-unstable) with a few patches.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 18.03.git.33de64e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(teto): `"nixos-17.09.3159.c665fcca9e7, nixos-unstable-18.03pre130932.cc4677c36ee"`
 - channels(root): `"nixos-18.03pre130932.cc4677c36ee, nixos-unstable"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37417
