From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lid close event gets handled incorrect
Date: Thu, 22 Aug 2019 20:05:09 +0000
Message-ID: <67295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67295
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. If I close my lid with the Notebook in docking station and shut down my monitor it suspends
2. if I unplug my notebook from everything and close the lid it stays awake (ignore).

**Expected behavior**
The opposite, in docking station it should never suspend automatically, without power/dockingstation it should suspend if I close the lid.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173147.77295b0bd26 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(black): `"nixos-19.03.173147.77295b0bd26"`
 - channels(root): `"nixos-19.03.173147.77295b0bd26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

> /etc/systemd/logind.conf 
> [Login]
> KillUserProcesses=no
> HandleLidSwitch=suspend
> HandleLidSwitchDocked=ignore
> HandleLidSwitchExternalPower=suspend

It's a Thinkpad X250
(after a fresh reboot in lightdm / exwm)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67295
