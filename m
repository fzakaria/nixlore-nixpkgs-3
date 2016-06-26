From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Eclipse with Marketplace does not work (glib gschemas error)
Date: Sun, 26 Jun 2016 15:33:22 +0000
Message-ID: <16521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16521
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Marketplace plugin does not work with eclipse.
### Steps to reproduce
1. Install eclipse (nix-env -iA nixos.eclipses.eclipse-platform)
2. Run eclipse, install Marketplace addon
3. Try to open Marketplace (Help -> Eclipse Marketplace) -> crash

Error:

```
(Eclipse:14788): GLib-GIO-ERROR **: No GSettings schemas are installed on the system
```

There is no more errors/debug messages.

I tried to install (nix-env -iA nixos.gnome3.gsettings_desktop_schemas) but it didn't help.
## Technical details
- System: NixOS: 16.09pre84674.fbde3a7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre85363.886c03a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16521
