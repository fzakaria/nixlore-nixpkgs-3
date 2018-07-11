From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: service not restarted after config change
Date: Wed, 11 Jul 2018 12:41:44 +0000
Message-ID: <43341.c404154842@nixpkgs.nixlore.dev>
In-Reply-To: <43341@nixpkgs.nixlore.dev>
References: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341#issuecomment-404154842
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not a problem on 18.03!

```
[root@nixos:~]# nixos-rebuild switch --upgrade
unpacking channels...
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/svq6xgma07iyh4a81pd1dbp9kfxr157j-sshd_config.drv
  /nix/store/v81gss9fw0csy13s9nkgg5j6d0x2r6v9-unit-sshd.service.drv
  /nix/store/2kvv91jj9l3nbkaikr7kcl7wwi3f58wk-system-units.drv
  /nix/store/wiyks7563c1wdnzk9qf35afrm0ifa5wl-etc.drv
  /nix/store/3lbf44kpyh7b3iwd467c91sff1k9wikj-nixos-system-ethmoid-18.03.132847.aec217852f2.drv
building '/nix/store/svq6xgma07iyh4a81pd1dbp9kfxr157j-sshd_config.drv'...
building '/nix/store/v81gss9fw0csy13s9nkgg5j6d0x2r6v9-unit-sshd.service.drv'...
building '/nix/store/2kvv91jj9l3nbkaikr7kcl7wwi3f58wk-system-units.drv'...
building '/nix/store/wiyks7563c1wdnzk9qf35afrm0ifa5wl-etc.drv'...
building '/nix/store/3lbf44kpyh7b3iwd467c91sff1k9wikj-nixos-system-ethmoid-18.03.132847.aec217852f2.drv'...
activating the configuration...
setting up /etc...
setting up tmpfiles
restarting the following units: sshd.service
the following new units were started: plymouth-quit.service
```
Maybe because here also the service unit changes.

```
[root@nixos:~]# systemctl status sshd.service
● sshd.service - SSH Daemon
   Loaded: loaded (/nix/store/rvd9b30rp4vw1n497ccz52y17xxz7sk9-unit-sshd.service/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2018-07-11 14:36:50 CEST; 2min 22s ago
  Process: 30237 ExecStartPre=/nix/store/cjifjq1j5zcfc4xq4mfm1cn682hhznfc-unit-script/bin/sshd-pre-start (code=exited, status=0/SUCCESS)
 Main PID: 30239 (sshd)
    Tasks: 1 (limit: 4915)
   CGroup: /system.slice/sshd.service
           └─30239 /nix/store/dk3hbw2lvhq4y3fgli1vjzk77fklj7n8-openssh-7.6p1/bin/sshd -f /nix/store/j4fp1vv9s0szhh0mxsmjlxd4zsn68qa8-sshd_config
```
The `sshd_config` used here has a path directly to nix-store. In master it is `/etc/ssh/sshd_config` (which is a symlink into nix store).
