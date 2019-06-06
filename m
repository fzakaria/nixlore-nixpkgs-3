From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd: systemd-journal-gatewayd.socket exists but is invalid when services.journald.enableHttpGateway = false
Date: Thu, 06 Jun 2019 10:18:43 +0000
Message-ID: <62766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62766
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
We load an invalid unit when `enableHttpGateway  = false`

The cause:

1. We do not include the upstream unit when it is disabled (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/systemd.nix#L162)

2. This line creates an empty unit when `enableHttpGateway` is false.  This should be fine _if_ the upstream unit exist, as we will generate an empty **override** unit, but because the upstream unit doesn't exist when `enableHttpGateway = false` we create a **new** empty unit which has invalid contents, instead of overriding an existing unit with no new information

## Potential Fix

Two options:

1.  Always include the upstream unit, but only have the optional `wantedBy = "sockets.target`  <-- I prefer this one

2.  Bubble up the conditional, such that we do not create an empty `systemd-journal-gatewayd` unit:
```
systemd.sockets = mkIf (enaleHttpGateway) { sockets.systemd-journal-gatewayd.wantedBy = "sockets.target"; }
```
### Steps to reproduce
```
[arian@t430s:/var/lib/machines/nginx/etc]$ systemctl status systemd-journal-gatewayd.socket 
● systemd-journal-gatewayd.socket
   Loaded: bad-setting (Reason: Unit systemd-journal-gatewayd.socket has a bad unit file setting.)
   Active: inactive (dead)

Jun 06 12:10:45 t430s systemd[1]: systemd-journal-gatewayd.socket: Unit has no Listen setting (ListenStream=, ListenDatagram=, ListenFIFO=, ...). Refusing.

[arian@t430s:/var/lib/machines/nginx/etc]$ systemctl cat systemd-journal-gatewayd.socket 
# /nix/store/kjdfr6g1yzwrhql726hiaghab4lwhwjb-unit-systemd-journal-gatewayd.socket/systemd-journal-gatewayd.socket
[Unit]

[Socket]


```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62766
