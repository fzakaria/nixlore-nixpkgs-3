From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot switch users
Date: Wed, 24 Jan 2018 11:01:21 +0000
Message-ID: <34221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34221
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I try to switch user I go to the lock screen instead of the user selection screen,even when selecting the switch user button from the lock screen
From my `/etc/nixos/configuration.nix`:

```
  services.xserver={
    desktopManager.plasma5.enable = true;
    displayManager.sddm={
      enable = true;
      autoLogin={
        user="pasquale";
        enable=true;
      };
    };

  };
```
### Steps to reproduce
- Enable the above configuration 
- Try and fail to switch users


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.76, NixOS, 18.03pre125130.3a763b91963 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.12pre5810_5d5b931f`
 - channels(root): `"nixos-18.03pre125130.3a763b91963"`
 - channels(pasquale): `"nixos-18.03pre125130.3a763b91963"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34221
