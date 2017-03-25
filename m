From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables service cannot be restarted due to checkscript
Date: Sat, 25 Mar 2017 13:45:32 +0000
Message-ID: <24318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24318
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When disabling the standard firewall, enabling `nftables` and rebuilding you get this error:
```
Mar 25 14:13:28 aaa systemd[1]: Starting nftables firewall...
Mar 25 14:13:28 aaa zzsj0icb2fam0z873ysn9aqwycs89i45-nftables-check[3800]: Unload ip_tables before using nftables!
Mar 25 14:13:28 aaa systemd[1]: nftables.service: Main process exited, code=exited, status=1/FAILURE
```
I thought maybe I need to reboot. So I rebooted, and checked the status of the service:
```
$ sudo systemctl status nftables
● nftables.service - nftables firewall
   Loaded: loaded (/nix/store/9mp8sip91shc3vv4dnlss26jmljaln9v-unit-nftables.service/nftables.service; enabled; vendor preset: enabled)
   Active: active (exited) since Sat 2017-03-25 14:25:47 CET; 13s ago
  Process: 703 ExecStart=/nix/store/zzsj0icb2fam0z873ysn9aqwycs89i45-nftables-check (code=exited, status=0/SUCCESS)
 Main PID: 703 (code=exited, status=0/SUCCESS)
```
It is started, however when I try to restart it I get this error:
```
$ sudo systemctl restart nftables
Job for nftables.service failed because the control process exited with error code.
See "systemctl status nftables.service" and "journalctl -xe" for details.

$ sudo systemctl status nftables
● nftables.service - nftables firewall
   Loaded: loaded (/nix/store/9mp8sip91shc3vv4dnlss26jmljaln9v-unit-nftables.service/nftables.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sat 2017-03-25 14:26:04 CET; 961ms ago
  Process: 1526 ExecStop=/nix/store/ahi094q2ylp1j3afapim2x49frsbvj5r-nftables-0.7/bin/nft flush ruleset (code=exited, status=0/SUCCESS)
  Process: 1535 ExecStart=/nix/store/zzsj0icb2fam0z873ysn9aqwycs89i45-nftables-check (code=exited, status=1/FAILURE)
 Main PID: 1535 (code=exited, status=1/FAILURE)
      CPU: 14ms

Mar 25 14:26:04 aaa systemd[1]: Starting nftables firewall...
Mar 25 14:26:04 aaa zzsj0icb2fam0z873ysn9aqwycs89i45-nftables-check[1535]: Unload ip_tables before using nftables!
Mar 25 14:26:04 aaa systemd[1]: nftables.service: Main process exited, code=exited, status=1/FAILURE
Mar 25 14:26:04 aaa systemd[1]: Failed to start nftables firewall.
Mar 25 14:26:04 aaa systemd[1]: nftables.service: Unit entered failed state.
Mar 25 14:26:04 aaa systemd[1]: nftables.service: Failed with result 'exit-code'.
```
This also happens when you make changes to nftables and run `nixos-rebuild switch`.
Which forces you to reboot everytime you make changes to the ruleset.

## Steps to reproduce

1. Add the following to your `configuration.nix`:

   ```
   networking.firewall.enable = false;

   networking.nftables = {
     enable  = true;
     ruleset = ''
       table ip filter {
         chain input {
           type filter hook input priority 0;
           policy drop;

           iifname lo accept;

           ct state {established, related} accept;
         }

         chain output {
           type filter hook output priority 0;
           policy accept;
         }

         chain forward {
           type filter hook forward priority 0;
           policy accept;
         }
       }
     '';
   };
   ```
2. Run `sudo nixos-rebuild switch`
3. You should see the service failure
4. Reboot
5. Make changes to your nftables ruleset
6. Run `sudo nixos-rebuild switch`
7. You should see the service failure

## Environment
```
$ nixos-version
17.03beta685.1dbb962 (Gorilla)
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-17.03
```
## What I have tried so far

I tried unloading the `ip_tables` module, but I couldn't do that:
```
$ sudo modprobe -r ip_tables
modprobe: FATAL: Module ip_tables is in use.
```
I checked that the blacklisting actually is there:
```
$ nixos-option boot.blacklistedKernelModules
Value:
[ "usblp" "ip_tables" "nouveau" "nvidiafb" ]
```
I checked that the modprobe config actually contains the module:
```
$ cat /etc/modprobe.d/nixos.conf | grep ip_tables
blacklist ip_tables
```
I checked dmesg for information about the module. Seems like it is not allowed
to be loaded, but then it is loaded anyway:
```
$ dmesg | grep ip_tables
[    3.833365] systemd[1]: Module 'ip_tables' is blacklisted
[   10.286336] ip_tables: (C) 2000-2006 Netfilter Core Team
```
I checked `lsmod` for information about modules loaded in relation to
`ip_tables`:
```
$ lsmod | grep ip_tables
ip_tables              24576  2 iptable_filter,iptable_nat
x_tables               28672  5 ip_tables,iptable_filter,ipt_MASQUERADE,xt_addrtype,xt_conntrack
```
I checked module information of `ip_tables`:
```
$ modinfo ip_tables
filename:       /run/current-system/kernel-modules/lib/modules/4.9.17/kernel/net/ipv4/netfilter/ip_tables.ko.xz
description:    IPv4 packet filter
author:         Netfilter Core Team <coreteam@netfilter.org>
license:        GPL
depends:        x_tables
intree:         Y
vermagic:       4.9.17 SMP mod_unload
```
I checked module information of `x_tables`:
```
$ modinfo x_tables
filename:       /run/current-system/kernel-modules/lib/modules/4.9.17/kernel/net/netfilter/x_tables.ko.xz
description:    {ip,ip6,arp,eb}_tables backend module
author:         Harald Welte <laforge@netfilter.org>
license:        GPL
depends:
intree:         Y
vermagic:       4.9.17 SMP mod_unload
```
cc @Jookia @Mic92

Please let me know if I can provide anymore information!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24318
