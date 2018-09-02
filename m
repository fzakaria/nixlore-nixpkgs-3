From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vivaldi browser (chromium) unable to use pepperFlash and widevine plugins
Date: Sun, 02 Sep 2018 12:10:59 +0000
Message-ID: <45947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45947
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey there!

## Issue description
See title: I am unable to watch anything on twitch.tv (flash) or netflix/amazon (widevine) on the chromium-based vivaldi browser.


### Steps to reproduce
- Install vivaldi package
- add
```
  programs.chromium.enable = true;
  nixpkgs.config = {
    allowUnfree = true;
    chromium = {
      enablePepperFlash = true;
      enablePepperPDF = true;
      enableWideVine = true;
    };
  };
```
to /etc/nixos/configuration.nix.
- try to watch anything on twitch.tv or netflix/amazon.


## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.133185.a960b87ac21 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`


Cheers!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45947
