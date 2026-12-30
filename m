From: "SpiderUnderUrBed" <SpiderUnderUrBed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cosmic sets QT_QPA_PLATFORMTHEME/platformTheme to qt5ct which messes with the KDE PLASMA themeing
Date: Wed, 30 Dec 2026 01:37:45 +0000
Message-ID: <609235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609235
X-GitHub-Login: SpiderUnderUrBed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230013745.r8mXyaBHnTQK91i1KBtEdw_g2o559HMn8UNjmVsgQcs@z>

Cosmic sets platformTheme to qt5ct, which has lead to a severely degraded theming for KDE plasma

https://github.com/user-attachments/assets/c8588c52-34e3-4d88-b59d-f2cb6a770994

This has been confirmed by a KDE dev [here](https://discuss.kde.org/t/broken-breeze-dark-theme/52431/8?u=spiderunderurbed)

I would like to keep both desktops, from what I can see, it is set here:
```
[spiderunderurbed@daspidercave:/etc/nixos]$ grep -nE 'platformTheme|qt5ct' /nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source/nixos/modules/services/desktop-managers/cosmic.nix
144:      platformTheme = lib.mkDefault "qt5ct";

```
I would like it if this setting could set the specific platform theme desktop environment variable if you are on that desktop/session, rather than it affecting all desktops, or possibly only KDE.

If nixos modules cannot do this, and this can only be done in home-manager, that would also be fine.

CC:
@alyssais
@nyabinary
@HeitorAugustoLN
@Pandapip1
@a-kenji
@drakon64
@thefossguy
(apologies if I was not supposed to @ the team maintaining the cosmic modules, I assume this is what I am supposed to do, I got this from evaling lib.teams.cosmic.members)

System info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.66, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`
```
Thank you.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609235
