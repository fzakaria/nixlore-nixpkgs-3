From: "vielmetti" <vielmetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard configuration does not survive upgrade from 18.03 to 18.09
Date: Sun, 09 Dec 2018 07:00:09 +0000
Message-ID: <51773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51773
X-GitHub-Login: vielmetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm doing this mostly right, but this is a first-time user of NixOS, and there might be something else I messed up.

## Issue description

Wireguard, which was working find in 18.03, fails to come up when I do a channel upgrade to 18.09.

### Steps to reproduce

1. Boot NixOS 18.03 on Packet.
2. Install Wireguard according to directions.
3. Change to the 18.09 channel.
4. Wireguard fails to come up with this error message:

```
warning: the following units failed: wireguard-wg0.service

● wireguard-wg0.service - WireGuard Tunnel - wg0
   Loaded: loaded (/nix/store/4ayrhns5x1q7ma8rilad6g6k7qpx62zr-unit-wireguard-wg0.service/wireguard-wg0.service; enabled; vendor preset: enabled)
   Active: failed (Result: exit-code) since Sun 2018-12-09 06:53:46 UTC; 56ms ago
  Process: 23839 ExecStopPost=/nix/store/nba7kfi606kmbni1gfr2hixfxbq4rs86-unit-script-wireguard-wg0-post-stop (code=exited, status=1/FAILURE)
  Process: 23837 ExecStart=/nix/store/bsj3b4vav9pxv1vnfcvvbkab2vx0cp0d-unit-script-wireguard-wg0-start (code=exited, status=1/FAILURE)
 Main PID: 23837 (code=exited, status=1/FAILURE)

Dec 09 06:53:46 t.nixos.worksonarm.com systemd[1]: Starting WireGuard Tunnel - wg0...
Dec 09 06:53:46 t.nixos.worksonarm.com bsj3b4vav9pxv1vnfcvvbkab2vx0cp0d-unit-script-wireguard-wg0-start[23837]: modprobe: FATAL: Module wireguard not found in directory /run/booted-system/kernel-modules/lib/modules/4.14.48
Dec 09 06:53:46 t.nixos.worksonarm.com systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 06:53:46 t.nixos.worksonarm.com nba7kfi606kmbni1gfr2hixfxbq4rs86-unit-script-wireguard-wg0-post-stop[23839]: Cannot find device "wg0"
Dec 09 06:53:46 t.nixos.worksonarm.com systemd[1]: wireguard-wg0.service: Control process exited, code=exited status=1
Dec 09 06:53:46 t.nixos.worksonarm.com systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
Dec 09 06:53:46 t.nixos.worksonarm.com systemd[1]: Failed to start WireGuard Tunnel - wg0.
warning: error(s) occurred while switching to the new configuration

```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 18.09.1574.135a7f9604c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1574.135a7f9604c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51773
