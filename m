From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kwallet doesn't unlock on login
Date: Fri, 27 Sep 2019 05:41:40 +0000
Message-ID: <69632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69632
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I've set Kwallet to unlock automatically on login but it doesn't unlock.

I'm **not** using KDE but my own i3-based environment, but I tested that this happens on Xfce too. I've tried SDDM and LightDM as my display manager, both fail to unlock the wallet.

I'm using recent nixos-unstable so I have the fix from this issue: #62045 That was supposed to fix on LightDM but the wallet still isn't unlocking with LightDM either.

This issue is related to KDE: #68316 But perhaps it's the same issue.

**To Reproduce**

Key parts in `configuration.nix`:

```
    services.xserver = {
      enable = true;
      displayManager.sddm.enable = true; # or lightdm
      desktopManager.xfce.enable = true;
    };

    security.pam.services = {
      gdm.enableKwallet = true;
      kdm.enableKwallet = true;
      lightdm.enableKwallet = true;
      sddm.enableKwallet = true;
      slim.enableKwallet = true;
    };

    environment.systemPackages = with pkgs; [
      kdeFrameworks.kwallet
      kdeApplications.kwalletmanager
    ];

```

Note: Kwallet must have the same password as the user login.

Steps to reproduce the behavior:

0. (Log out and restart the display manager?)
1. Log in to Xfce.
2. Open `kwalletmanager5`.
3. The wallet is locked.

**Expected behavior**

The wallet should be unlocked.

**Metadata**

```
]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03.git.0adcf14 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/etc/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69632
