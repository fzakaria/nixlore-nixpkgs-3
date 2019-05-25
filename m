From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Wallet not unlocked with LightDM
Date: Sat, 25 May 2019 11:26:47 +0000
Message-ID: <62045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62045
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using the LightDM window manager and logging into a Plasma session, the KDE wallet does not unlock. In particular, starting Chromium causes a popup to enter the password to unlock the wallet (and if you don't, all your site logins are lost). This does not happen with SDDM.

What's interesting is that `/etc/pam.d/lightdm` does contain the line which should make this work:
```
session optional /nix/store/hbb9c23db2fc7bz8rgvch6q5h0rjfqh2-kwallet-pam-5.14.5/lib/security/pam_kwallet5.so kwalletd=/nix/store/4id5yfbkfsam2dlb3ayvrw130w06x59m-kwallet-5.54.0-bin/bin/kwalletd5
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.44, NixOS, 19.03.git.67a0c0d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - nixpkgs: `/etc/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62045
