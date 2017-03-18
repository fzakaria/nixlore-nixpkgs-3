From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Graphical applications do not use Ubuntu's gtk theme correctly
Date: Sat, 18 Mar 2017 11:45:03 +0000
Message-ID: <24006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24006
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When starting a GUI application on Ubuntu one gets the following warnings printed to stderr. The theme of the GUI program is not the same as the rest of the system.

```
Gtk-Message: Failed to load module "overlay-scrollbar"
Gtk-Message: Failed to load module "atk-bridge"
Gtk-Message: Failed to load module "canberra-gtk-module"
GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

### Steps to reproduce

```
$ nix-shell -p electron --run electron
```

Additionally one can resize the window so that a scrollbar is present; observe that this isn't the Ubuntu 'overlay scrollbar'.

## Technical details

* System: Ubuntu 16.10
* Nix version: nix-env (Nix) 1.11.7
* Nixpkgs version: 17.09pre102933.26625c9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24006
