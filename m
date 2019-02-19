From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard module issue / upgrade 18.09 -> 19.03
Date: Tue, 19 Feb 2019 09:57:53 +0000
Message-ID: <56040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56040
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgraded my system to 19.03. Wireguard service fails with:

```
Feb 19 10:30:30 fion systemd[1]: Starting WireGuard Tunnel - wg0...
Feb 19 10:30:32 fion vpsgyw8mg48k1fa9r8f4ym5031mkr683-unit-script-wireguard-wg0-start[3620]: modprobe: FATAL: Module wireguard not found in directory /run/booted-system/kernel-modules/lib/modules/4.14.88
Feb 19 10:30:32 fion systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=1/FAILURE
Feb 19 10:30:32 fion 9agw5bcpff1nr2amdwhvnwpd2sid64jv-unit-script-wireguard-wg0-post-stop[3680]: Cannot find device "wg0"
Feb 19 10:30:32 fion systemd[1]: wireguard-wg0.service: Control process exited, code=exited status=1
Feb 19 10:30:32 fion systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
Feb 19 10:30:32 fion systemd[1]: Failed to start WireGuard Tunnel - wg0.

```
This is strange since wireguard module is correctly loaded with my current kernel:

```
[root@fion:~]# uname -a
Linux fion 4.14.88 #1-NixOS SMP Thu Dec 13 08:18:54 UTC 2018 x86_64 GNU/Linux

[root@fion:~]# lsmod | grep wireguard
wireguard             225280  0
ip6_udp_tunnel         16384  1 wireguard
udp_tunnel             16384  1 wireguard
ipv6                  483328  70 nf_conntrack_ipv6,ip6t_rpfilter,nf_defrag_ipv6,wireguard
```

However the module is missing somehow:

```
[root@fion:~]# find -L /run/booted-system/kernel-modules/lib/modules/4.14.88/ -name '*wireguard*'
```

But it's available with the new kernel from 19.03:
```
[root@fion:~]# find -L /run/current-system/kernel-modules/lib/modules/4.14.99/ -name '*wireguard*'
/run/current-system/kernel-modules/lib/modules/4.14.99/extra/wireguard.ko.xz
```

### Steps to reproduce



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.88, NixOS, 19.03.git.020e024 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56040
