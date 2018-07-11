From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sshd: service not restarted after config change
Date: Wed, 11 Jul 2018 11:30:30 +0000
Message-ID: <43341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43341
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

config was not active until i run `systemctl restart sshd`.

maybe this is intentional, so ssh connections are not disconncted? in such a case there should be a hint for the user to restart manually!

### Steps to reproduce

1. edit config `nano /etc/nixos/configuration.nix`
2. `nixos-rebuild switch`
```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/h9d1wkgww4794nxxbpsp81m5yicvq308-etc-sshd_config.drv
  /nix/store/0pf7g2fdal4m760gfmazr8h9ma3ylrpd-etc.drv
  /nix/store/k8wl8gfxfkgbnvk8m9sy4ggkcdsz1n78-nixos-system-nixos-18.09pre145524.2a8a5533d18.drv
building '/nix/store/h9d1wkgww4794nxxbpsp81m5yicvq308-etc-sshd_config.drv'...
building '/nix/store/0pf7g2fdal4m760gfmazr8h9ma3ylrpd-etc.drv'...
building '/nix/store/k8wl8gfxfkgbnvk8m9sy4ggkcdsz1n78-nixos-system-nixos-18.09pre145524.2a8a5533d18.drv'...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
setting up tmpfiles
```

3. `systemctl status sshd`
```
● sshd.service - SSH Daemon
   Loaded: loaded (/nix/store/z6i9a6k47bl1dh371vasj1ri6yyq4qha-unit-sshd.service/sshd.service; enabled; vendor preset: enabled)
   Active: active (running) since Wed 2018-07-11 10:21:25 UTC; 51min ago
 Main PID: 661 (sshd)
    Tasks: 1 (limit: 2385)
   Memory: 6.9M
   CGroup: /system.slice/sshd.service
           └─661 /nix/store/amyv4cr6kmbwpdj9f1v2gyyv68yj546q-openssh-7.7p1/bin/sshd -f /etc/ssh/sshd_config
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.53, NixOS, 18.09pre145524.2a8a5533d18 (Jellyfish)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43341
