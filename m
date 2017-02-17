From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Touchpad is affected after suspend
Date: Fri, 17 Feb 2017 08:27:37 +0000
Message-ID: <22894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22894
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is a two-fold issue that is related to #20189.
On a laptop where the touchpad works out of the box with NixOS (HP EliteBook), that is without changing the value of any of the following two options:

    services.xserver.synaptics.enable
    services.xserver.libinput.enable

the touchpad starts bugging after suspend (pass in absolute mode as described in the aforementioned issue).

If I add:

    services.xserver.synaptics.enable = true;

to my configuration, it solves the problem.

If instead I add:

    services.xserver.libinput.enable = true;

to my configuration, it solves partially the problem but the two-fingers vertical scrolling is inverted!

Given that @dezgeg said on the other issue that

> I guess we can just set services.xserver.libinput.enable = true; by default. According to Arch wiki, the synaptics driver is deprecated / not updated anymore.

I assumed it would be better to use the latter solution than the former but it has this scrolling problem...

### Steps to reproduce

Boot, call `systemctl suspend`, wake up, try the touchpad.

## Technical details

* System: 16.09.1623.74f24c7 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1623.74f24c7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22894
