From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kodi blanks display after a few minutes idle
Date: Sun, 19 May 2019 19:43:25 +0000
Message-ID: <61719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61719
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Just updated from 17.09 to 19.03 and now after no action for a while the screen goes dark, as a side issue I can't "wake it up" with my xbox controller, but with a keyboard I can.

But the real question is why does it fall asleep at all. I find nothing in kodi settings and I even added logind ignore behaviour:

``` 
services.logind.extraConfig = "IdleAction=ignore";
```
logind.conf 
```
[Login]
KillUserProcesses=no
HandleLidSwitch=suspend
HandleLidSwitchDocked=ignore
HandleLidSwitchExternalPower=suspend
IdleAction=ignore
```

ok just tested it without my ".kodi" directory and the same result, so it must be something nixos / xorg related, after 10 minutes the screen goes blank.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.42, NixOS, 19.03.172604.7cd2e4ebe8c (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172604.7cd2e4ebe8c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61719
