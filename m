From: "boj" <boj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrade to 18.03 results in herbsluftwm window nav resetting keyboard layout
Date: Thu, 05 Apr 2018 11:29:58 +0000
Message-ID: <38458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38458
X-GitHub-Login: boj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I upgraded to 18.03 this evening. My keyboard layout is getting forced to jp each and every time I navigate between windows. At one point in time I did use a jp keyboard, but lately I am back on a US layout and have set my configuration accordingly.

### Steps to reproduce

Not entirely sure.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131792.becbe4dbe16 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, unstable-18.09pre134503.e7d77fecfe2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Relevant part of my configuration.nix
```
    xserver = {
      enable = true;
      layout = "us";
      videoDrivers = [ "intel" ];
      xrandrHeads = [ "DP1-1" "eDP1" ];
      windowManager.default = "herbstluftwm";
      windowManager.herbstluftwm = {
        enable = true;
        configFile = "/home/bojo/.config/herbstluftwm/autostart";
      };
    };
```
Queries:
```
$ localectl status
   System Locale: LANG=en_US.UTF-8
       VC Keymap: us
      X11 Layout: us
       X11 Model: pc104
     X11 Options: terminate:ctrl_alt_bksp
$ setxkbmap -query
rules:      evdev
model:      pc104
layout:     jp,us  <- This goes back to "us" if I restart herb
variant:    ,
options:    terminate:ctrl_alt_bksp
```
The above layout in the setxkbmap resets if I swap back and forth between two windows.

Ping @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38458
