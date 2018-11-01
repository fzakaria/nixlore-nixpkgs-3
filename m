From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Intel Wireless 7260 not detected
Date: Thu, 01 Nov 2018 09:52:23 +0000
Message-ID: <49580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49580
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I installed Nixos 18.09 on a Thinkpad T440p with the stable channel but my wifi card isn't detected.
with `lspci` I can see the interface but not with an `ip a`.
I tried different things like :
```
boot.kernelModules = [ "iwlwifi" ];
boot.extraModprobeConfig = ''
  options iwlwifi bt_coex_active=0 power_save=Y
  options iwldvm force_cam=N
'';

```
### Steps to reproduce
```
# lscpi
[...]
03:00.0 Network controller: Intel Corporation Wireless 7260 (rev bb)
```
```
# ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host 
       valid_lft forever preferred_lft forever
2: enp0s25: <NO-CARRIER,BROADCAST,MULTICAST,UP> mtu 1500 qdisc pfifo_fast state DOWN group default qlen 1000
    link/ether 68:f7:28:a7:d8:45 brd ff:ff:ff:ff:ff:ff
```
## Technical details

My system infos :
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.14.76, NixOS, 18.09.932.09195057114 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49580
