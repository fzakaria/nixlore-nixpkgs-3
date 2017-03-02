From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx do not build because fcitx-qt5 is missing
Date: Thu, 02 Mar 2017 16:11:01 +0000
Message-ID: <23395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23395
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Seems nixpkgs/pkgs/tools/inputmethods/fcitx/wrapper.nix cannot find qt55.fcitx-qt5
```
error: attribute ‘fcitx-qt5’ missing, at /nix/store/65baqydk8xpzj9radfdi232yhxwk290f-nixos-17.09pre102441.45344fd/nixos/pkgs/tools/inputmethods/fcitx/wrapper.nix:6:36
```
Not sure what is the best way to fix this.

### Steps to reproduce
configuration.nix:
```
i18n.inputMethod = {
  enabled = "fcitx";
  fcitx.engines = with pkgs.fcitx-engines; [ chewing mozc ] ;
};
```
Then `nixos-rebuild build`
## Technical details

* Nixpkgs version: `17.09pre102441.45344fd`

cc @ericsagnes , thank you very much

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23395
