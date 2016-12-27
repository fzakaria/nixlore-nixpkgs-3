From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild switch/test issue with GNOME
Date: Tue, 27 Dec 2016 14:31:49 +0000
Message-ID: <21439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21439
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A couple of times now I've been "locked out" of the GNOME desktop after having run "nixos-rebuild switch/test" on nixpkgs master branch. What happens is the graphical session disappears (black screen) and I can only access virtual terminals on Ctrl-Alt+F2..F6.

When this happens, I see this in the journal:

```
...
org.gnome.Shell.desktop[3217]: Window manager warning: Failed to set power save mode for output HDMI-2: Permission denied
org.gnome.Shell.desktop[3217]: Window manager warning: Failed to set power save mode for output HDMI-2: Permission denied
.gnome-shell-wr[3217]: Failed to set CRTC mode 1680x1050: Permission denied
```

### Steps to reproduce
Doing "nixos-rebuild switch/test" on a NixOS unstable system with GNOME, where the currently running configuration is old/different enough (compared to new) to affect the desktop session. (As far as I can tell.)

## Technical details

* System: NixOS unstable
* Nix version: 1.11.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21439
