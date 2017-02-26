From: "nihilx7e3" <nihilx7e3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wi-Fi fails to work when connman is enabled with networking.connman.enable = true.
Date: Sun, 26 Feb 2017 00:11:57 +0000
Message-ID: <23196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23196
X-GitHub-Login: nihilx7e3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When connman is enabled with `networking.connman.enable = true`, connman fails to see Wi-Fi. It will not be listed in technologies & when running `enable wifi` in `connmanctl` you will get the cryptic & confusing error `Error wifi: Method "SetProperty" with signature "sv" on interface "net.connman.Technology" doesn't exist`

Oddly enough, connman works fine when  ` networking.connman.enable = false` & `networking.wireless.enable = true` (specifically, when wpa_supplicant is running, which of course also requires a valid wpa_supplicant.conf otherwise it'll fail.) & `connmand` is manually run as root.

### Steps to reproduce

1.Put `networking.connman.enable = true` in configuration.nix.
2. Run `nixos-rebuild switch --upgrade`

## Technical details

* System: 17.03pre101839.53a2baa (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: 17.03pre101839.53a2baa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23196
