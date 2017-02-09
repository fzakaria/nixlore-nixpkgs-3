From: "Soundtoxin" <Soundtoxin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PCF fonts no longer selectable via lxappearance or via termite config
Date: Thu, 09 Feb 2017 23:23:04 +0000
Message-ID: <22607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22607
X-GitHub-Login: Soundtoxin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Recently I have done a few things. To name the major ones, I setup the unstable NixOS channel, then later updated all my packages to the unstable versions. I also changed from imperative to declarative package management, and after all that rebooted. At this point my terminal font, Tewi, does not show up properly anymore. My config is the same and it worked fine before. It's also no longer in the list of fonts in lxappearance. I suspect this may be an upstream issue, since I have a very similar issue on Arch that I also could not solve.


### Steps to reproduce
    >use NixOS unstable channel
    >install tewi-font

![screenshot_2017-02-09_17-04-07](https://cloud.githubusercontent.com/assets/3146494/22807325/f04364fe-eeeb-11e6-8335-91eb800ea1d7.png)
Here's a screenshot showing a large amount of text on the left via a man page. You can see letters overlapping, weird spacing, etc. Also shown, my termite config showing that I am indeed using the Tewi font, also my nix configuration file to show I have the font's package installed. If there's any other info you need from me, please don't hesitate to ask.

## Technical details

* System: 17.03pre100522.01fef3f (Gorilla)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "17.03pre100522.01fef3f"

edit: have installed terminus_font to confirm it's also broken, just like on my Arch install. The same is probably true of lemon, although it's not packaged on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22607
