From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.physlock.lockOn.extraTargets does not lock after startup
Date: Fri, 29 Dec 2017 15:03:44 +0000
Message-ID: <33168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33168
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

``services.physlock.lockOn.extraTargets`` does not lock after startup when configured per the example in the help.

### Steps to reproduce

With this config:


```
services.xserver.displayManager.lightdm = {
  enable = true;
  autoLogin.enable = true;
  autoLogin.user = "magnetophon";
};

services.physlock = {
  enable = true;
  lockOn = {
    suspend = true;
    hibernate = true;
    extraTargets = ["display-manager.service"];
  };
```

I get this  error in ``systemctl status physlock.service``:


```
systemd[1]: Starting Physlock...
physlock-start[774]: physlock: Unable to detect user of tty1
```

It does work when I use:
```
services.xserver.displayManager.slim = {
  enable = true;
  defaultUser = "bart";
  autoLogin = true;
  extraConfig = ''
    sessionstart_cmd    ${pkgs.physlock}/bin/physlock -ds
  '';
};

```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.8, NixOS, 18.03pre123588.ade98dc442e (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(bart): `""`
 - channels(root): `"nixos-18.03pre123588.ade98dc442e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33168
