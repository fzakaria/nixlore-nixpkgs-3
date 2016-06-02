From: "martijnvermaat" <martijnvermaat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3: US alt-intl and altgr-intl keyboard layouts not available
Date: Thu, 02 Jun 2016 11:16:44 +0000
Message-ID: <15923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15923
X-GitHub-Login: martijnvermaat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Keyboard layouts with dead keys (e.g., US alt-intl) are not available in the Gnome 3 keyboard layout chooser.
### Steps to reproduce

In `/etc/nixos/configuration.nix`:

```
services.xserver.enable = true;
services.xserver.displayManager.gdm.enable = true;
services.xserver.desktopManager.gnome3.enable = true;
```

In Gnome 3, go to _Region and Language_, click on the plus sign to add an input source. Observe that there are many layouts available, including _English (United States)_, but no variants with dead keys (on my Debian system I use _English (US, internation with dead keys)_ which corresponds to the `alt-intl` variant of the `us` layout in X speak).
## Technical details
- System: 16.03.885.15e7e6e (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.885.15e7e6e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15923
