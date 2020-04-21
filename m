From: "juselius" <juselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphics disturbances and tearing in Firefox, OBS, and others
Date: Tue, 21 Apr 2020 09:20:47 +0000
Message-ID: <85663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85663
X-GitHub-Login: juselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

About two weeks ago, after an update of my Lenovo ThinkCentre 920q,  the graphics in Firefox started misbehaving badly. The graphics  is sluggish, and there is a kind of tearing effect during transitions (hover, tabs, scroll, etc., see videos below) . I was too stressed with work at the time it first occurred, and didn't have time to investigate. 

The problem does not affect all programs. All Chrome/Chromium/Electron apps are working fine. But at least the following apps are affected:

* Firefox
* OBS Studio (only menus!)
* Flameshot
* Simplescreenrecorder
* Remmina

Programs that work include:

* Google Chrome
* Krita
* Bluetooth and NetworkManager applets
* VS Code 
* Electron (wavebox, signal, keybase, slack)

By now I have tried all sorts of things, like disabling OpenGL, tweaking MESA drivers, tweaking the Intel graphics settings, upgrading to kernel 5.6, all to no avail.  At one point I thought it might be a hardware problem, and I updated all firmware. No change. Then I did a `nixos-update switch --upgrade` on my Lenovo Carbon X1 7th Gen, and got the same problem on that unit. It's clearly a software problem, most likely in some underlying library. I have tried to find common factors between apps that work and apps that don't using `ldd`, but I have not found the offending lib.

**To Reproduce**

Install NixOS unstable on rececent Lenovo hardware, perhaps?

**Expected behavior**

Clear and crisp graphics, without tearing.

**Screenshots**

Since the problem only occurs in transitions, I have added to movies. I'm sorry for the poor quality, I had to film the screen with my phone, since the screen captures came out perfect without the effect.

https://www.dropbox.com/s/3xs197vmq64jf7g/2020-04-21%2009.02.50.mov?dl=0
https://www.dropbox.com/s/9l34df4cknc6ta9/2020-04-21%2008.59.52.mov?dl=0

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.33, NixOS, 20.09pre222138.b3c3a0bd183 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.09pre222138.b3c3a0bd183"`
 - channels(jonas): `"home-manager, nixos-20.09pre222138.b3c3a0bd183"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85663
