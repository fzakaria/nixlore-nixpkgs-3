From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashplayer: download link broken (404)
Date: Wed, 14 Mar 2018 00:10:35 +0000
Message-ID: <36945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36945
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
trying https://fpdownload.adobe.com/get/flashplayer/pdc/28.0.0.161/flash_player_npapi_linux.x86_64.tar.gz
...
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download flash_player_npapi_linux.x86_64.tar.gz from any mirror
builder for ‘/nix/store/lrqdm648mcgrf8pxgr1p7wjl27q0vw72-flash_player_npapi_linux.x86_64.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/2ql5psqy2zq5mpnws77mg6d0vgf1m5bd-flashplayer-28.0.0.161.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/fj3x9ksfp5cs3bxr6ar5p294zyxh1n50-firefox-58.0.2.drv’: 1 dependencies couldn't be built
```

### Steps to reproduce

```
  environment.systemPackages = with pkgs; [
    firefoxWrapper
  ];

  nixpkgs.config = {

      firefox = {
       enableAdobeFlash = true;
      };
  };
```
as described here: https://nixos.wiki/wiki/Chromium

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.86, NixOS, 17.09.3150.c7f415b5225 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(davidak): `""`
 - channels(root): `"nixos-17.09.3150.c7f415b5225, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36945
