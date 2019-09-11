From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: localtimed fails to set time zone
Date: Wed, 11 Sep 2019 10:25:39 +0000
Message-ID: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Enabling the localtime service is not enough to make time zone setting work. After starting it I get unhelpful messages like this in the journal:

> localtimed: Failed to set timezone: Europe/Zurich

The time zone never changes.

**To Reproduce**
Steps to reproduce the behavior:
1. Set `services.localtime.enable = true;`
2. Set `time.timeZone = "UTC";` to work around #67673
3. `sudo nixos-rebuild switch`

**Expected behavior**

systemd-timedated should Just Work™.

**Additional context**

[Rebooting](https://github.com/NixOS/nixpkgs/issues/55288#issuecomment-500140886) does not help.

Removing  `time.timeZone = "UTC";`, rebuilding and rebooting also does not help.

Contributors: @dschrempf @deviant @xaverdh @rnhmjoj @volth @worldofpeace @domenkozar @lovesegfault Is it working for any of you? Any tips on what might be different? I've tried this on a few machines a few times now.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.03.173481.8a30e242181 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173481.8a30e242181"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

and

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.71, NixOS, 19.09pre192418.e19054ab3cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09pre192418.e19054ab3cd"`
 - channels(username): `"nixpkgs-20.03pre193309.c4196cca9ac"`
 - nixpkgs: `/home/username/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68489
