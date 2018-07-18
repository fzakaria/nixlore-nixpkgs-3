From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: Default certificate authorities aren't included in wineWow
Date: Wed, 18 Jul 2018 19:28:33 +0000
Message-ID: <43758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43758
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
It seems that the default certificate authorities aren't actually included in the wineWow build. If I try to install the Battle.net launcher, it'll fail and say it can't verify a digital signature. The default Wine 32-bit install has the proper authorities and installs correctly.
![image](https://user-images.githubusercontent.com/6174343/42902611-3a3707ca-8a9d-11e8-8801-3d0f596fc926.png)
The "More Help" links to https://eu.battle.net/support/en/article/161075, which has instructions for installing the DigiCert Root CA.


### Steps to reproduce
1. Download and install the regular `wineStaging`
2. Download the [Battle.net Installer](https://www.battle.net/download/getInstallerForGame?os=win&locale=enUS&version=LIVE&gameProgram=BATTLENET_APP) and run it with wineStaging
3. Take note of how Battle.net installs [without problems](https://i.imgur.com/0JTg83K.png).
4. Try again with the wineWow version of wineStaging (`(wineStaging.override { wineBuild = "wineWow"; })`)
5. See it fail at the signature verification stage.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.5, NixOS, 18.09.git.dae9cf6 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos"`
 - channels(isaac): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Please forgive me if this is actually an issue with Wine itself, but I'm almost 99% sure that it's an issue with how it's packaged under NixOS, since I've never seen this problem with another distribution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43758
