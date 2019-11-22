From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Autoupgrade fails on laptops with wi-fi
Date: Fri, 22 Nov 2019 23:19:50 +0000
Message-ID: <73945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73945
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `nixos-upgrade.service` fails if a network connection is not established within 5 seconds.

This effectively prevents the service from ever succeeding when resuming a laptop from sleep as the service times out before the wireless connection is established:

```
Nov 22 22:49:14 thinkpad systemd[1]: Starting NixOS Upgrade...
Nov 22 22:49:15 thinkpad gs25v701kgp642ma98xim4dk5c8hjcky-unit-script-nixos-upgrade-start[28974]: warning: unable to download 'https://nixos.org/channels/nixos-unstable': Couldn't resolve host name (6); retrying in 259 ms
Nov 22 22:49:15 thinkpad gs25v701kgp642ma98xim4dk5c8hjcky-unit-script-nixos-upgrade-start[28974]: warning: unable to download 'https://nixos.org/channels/nixos-unstable': Couldn't resolve host name (6); retrying in 670 ms
Nov 22 22:49:16 thinkpad gs25v701kgp642ma98xim4dk5c8hjcky-unit-script-nixos-upgrade-start[28974]: warning: unable to download 'https://nixos.org/channels/nixos-unstable': Couldn't resolve host name (6); retrying in 1379 ms
Nov 22 22:49:17 thinkpad gs25v701kgp642ma98xim4dk5c8hjcky-unit-script-nixos-upgrade-start[28974]: warning: unable to download 'https://nixos.org/channels/nixos-unstable': Couldn't resolve host name (6); retrying in 2477 ms
Nov 22 22:49:19 thinkpad gs25v701kgp642ma98xim4dk5c8hjcky-unit-script-nixos-upgrade-start[28974]: error: unable to download 'https://nixos.org/channels/nixos-unstable': Couldn't resolve host name (6)
Nov 22 22:49:19 thinkpad systemd[1]: nixos-upgrade.service: Main process exited, code=exited, status=1/FAILURE
Nov 22 22:49:19 thinkpad systemd[1]: nixos-upgrade.service: Failed with result 'exit-code'.
Nov 22 22:49:19 thinkpad systemd[1]: Failed to start NixOS Upgrade.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Set `system.autoUpgrade.enable = true;` on your laptop
2. Put the laptop to sleep before 04:40 (the default value of `system.autoUpgrade.dates`)
3. Resume the laptop 
4. Check `systemctl status nixos-upgrade.service`

**Expected behavior**
1. The system waits to start `nixos-upgrade.service` until the network is online (or increases the timeout to at least give it a chance of succeeding).

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - channels(dan): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73945
