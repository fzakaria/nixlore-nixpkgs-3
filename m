From: "kcalvinalvin" <kcalvinalvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling both module cmt.nix and plasma5.nix throws a failed assertion and build aborts
Date: Mon, 23 Sep 2019 08:29:31 +0000
Message-ID: <69282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69282
X-GitHub-Login: kcalvinalvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In configuration.nix, if you enable both xserver.services.desktopManager.plasma5 and xserver.services.cmt, assertion fails.

`assertion = !config.services.xserver.libinput.enable;`

Failed assertions:
- cmt and libinput are incompatible, you cannot enable both (in services.xserver).

**To Reproduce**
Steps to reproduce the behavior:
1. Enable both desktopManager.plasma5.enable and cmt.enable

**Expected behavior**
Failed assertion should happen

**Additional context**
Build with xserver.services.desktopManager.xfce works fine.

**Metadata**
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.75, NixOS, 20.03.git.6262e83 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information: kcalvinalvin

a list of nixpkgs attributes affected by the problem
`attribute: xserver.services.desktopManager.plasma5, xserver.services.cmt` 

a list of nixos modules affected by the problem
`module: plasma5.nix, cmt.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69282
