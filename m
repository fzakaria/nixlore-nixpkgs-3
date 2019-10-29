From: "StillerHarpo" <StillerHarpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: redshift service not working
Date: Tue, 29 Oct 2019 20:48:40 +0000
Message-ID: <72270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72270
X-GitHub-Login: StillerHarpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i try to start the redshift service i got the error

``Failed to start redshift.service: Unit redshift.service not found.``

The service file exists in /run/current-system/etc/systemd/user/redshift.service

relevant part in nixos config

```nix
redshift = {
      enable = true;
      brightness = {
        day = "0.8";
        night = "0.7";
      };
      temperature.night = 1501;
    };

```

**To Reproduce**
Steps to reproduce the behavior:
1. enable redshift in nixos config
2. run ``sudo nixos-rebuild test``
2. run ``systemctl --user start redshift.serice``

**Expected behavior**
redshift is starting

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.941.27a5ddcf747 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.941.27a5ddcf747, nixos-unstable-19.09pre183832.20b993ef2c9"`
 - channels(florian): `"home-manager, nixos-19.03.173489.af5481e9b77, nixos-unstable-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: redshift
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72270
