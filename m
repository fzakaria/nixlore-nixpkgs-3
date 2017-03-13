From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM xsessions doesn't work?
Date: Mon, 13 Mar 2017 15:55:50 +0000
Message-ID: <23848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23848
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using SDDM. Regardless of which desktop session I select (e.g. 'none + xmonad'), SDDM uses to the default display manager set in `configuration.nix` and xterm. 

Reviewing the xsession script provided in sddm.conf, it looks like somehow the xsession script gets called with unexpected arguments, since it does everything else - e.g. it sources my .xprofile and runs feh to set a background.

### Steps to reproduce

In `configuration.nix`:
```nix
  services.xserver = {
    displayManager.sddm.enable = true;
  }
  windowManager = {
    i3.enable = true;
    xmonad.enable = true;
    default = "i3";
  }
```

Restart X. Note that SDDM provides a dropdown for i3 and xmonad with and without xterm, but regardless what's selected, you get i3 and an xterm.

## Technical details

* System:  16.09.1803.40de598 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1803.40de598"

## Additional notes

My current workaround was simply to copy the xsession configured for SDDM into a personal .xsession and edit out the "setup" part. It means that I need to edit that file to choose my session, but at least I *can.* It'll also mean more work when updates happen (since the store paths of displayManagers are embedded in the file), so I'd prefer it as a temporary solution.

I'd hoped to be able to fix this for myself, but debugging proved difficult. To get a version of xsession that I could edit to add logging, I copied it, the desktops directory and the sddm.conf into a directory, edited them to refer to one another, and then linked /etc/sddm.conf to my edited config. Although the system log indicates that sddm-greeter read the .desktop files, the session dropdown is empty, and SDDM fails to provide any login at all - i.e. after accepting a password it simply stops. The log indicates that the fallback session is corrupt or something: `
sddm[5800]: Failed to find XDG session type for session "/var/lib/sddm/.desktop"`. I've got no idea why sddm-greeter doesn't like my .desktop files or how to proceed from here.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23848
