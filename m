From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nm-applet crash when connecting to l2tp vpn
Date: Mon, 18 Jun 2018 15:52:38 +0000
Message-ID: <42167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42167
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when trying to connect  to an (l2tp) vpn, the network-manager applet crashes
```
juin 19 09:33:15 jedha NetworkManager[768]: <debug> [1529368395.0465] agent-manager: req[0x196de50, :1.23/org.freedesktop.nm-applet/1000]: agent returned secrets for request [>
juin 19 09:33:15 jedha kernel: .nm-applet-wrap[1505]: segfault at 24fffffff8 ip 00007fd49fefd311 sp 00007ffe57676ad0 error 4 in libc-2.27.so[7fd49fe7c000+1aa000]
juin 19 09:33:15 jedha NetworkManager[768]: <debug> [1529368395.0466] settings-connection[0x186d770,cb25ed2a-989e-40a2-b646-f8f3c87309db]: (vpn:0x197b540) secrets returned fro>
juin 19 09:33:15 jedha NetworkManager[768]: <debug> [1529368395.0469] settings-connection[0x186d770,cb25ed2a-989e-40a2-b646-f8f3c87309db]: (vpn:0x197b540) secrets request comp>
juin 19 09:33:15 jedha NetworkManager[768]: <debug> [1529368395.0484] settings-connection[0x186d770,cb25ed2a-989e-40a2-b646-f8f3c87309db]: (vpn:0x197b540) new agent secrets pr>
juin 19 09:33:15 jedha systemd[1]: Started Process Core Dump (PID 30603/UID 0).
juin 19 09:33:15 jedha systemd[1411]: network-manager-applet.service: Main process exited, code=dumped, status=11/SEGV
juin 19 09:33:15 jedha NetworkManager[768]: <debug> [1529368395.1939] agent-manager: req[0x196de50, :1.23/org.freedesktop.nm-applet/1000]: agent unregistered or disappeared
juin 19 09:33:15 jedha .nm-connection-[30528]: Caught signal 15, shutting down...
juin 19 09:33:15 jedha systemd[1411]: network-manager-applet.service: Failed with result 'core-dump'.
juin 19 09:33:15 jedha systemd-coredump[30604]: Process 1505 (.nm-applet-wrap) of user 1000 dumped core.
juin 19 09:33:25 jedha gcr-prompter[30569]: 10 second inactivity timeout, quitting

```
Not sure how to get the core from systemd

### Steps to reproduce
Create an l2tp VPN, connect to it via Network Manager applet

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.11, NixOS, 18.09.git.3530693df36M (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-17.09.3200.f4f3e19eac8"`
 - channels(teto): `"nixos-unstable-18.09pre140920.5b468ea6b1d"`
 - nixpkgs: `/home/teto/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42167
