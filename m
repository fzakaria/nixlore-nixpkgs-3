From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposal: Change the default display manager
Date: Thu, 21 Jan 2016 03:24:36 +0000
Message-ID: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS version: 15.09.919.b3bba00 (Dingo)

---

SLiM has a few issues that make it a suboptimal choice for being the default display manager.

**User-unfriendly behavior**

if a user wants to enable Xfce, he could think that adding the following to `configuration.nix` is enough as mentioned in the [manual](https://nixos.org/nixos/manual/index.html#sec-x11):

``` nix
  services.xserver.desktopManager.xfce.enable = true;
```

But SLiM will propose a Xterm session by default.

To start Xfce, the user can:
- push `F1` to change to almost invisible "session: xterm" to "session:xfce", not documented on the github [mirror](https://github.com/data-modul/slim) (and the official site is [down](http://slim.berlios.de/)).
- disable `xterm` so SLiM sees only the xfce session

``` nix
  services.xserver.desktopManager.xfce.enable = true;
  services.xserver.desktopManager.xterm.enable = false;
```

**It is abandoned**

The official homepage is down, its development is [abandonned](https://wiki.archlinux.org/index.php/SLiM) since 2013, there is no available documentation and it is not fully compatible with [systemd](https://wiki.archlinux.org/index.php/SLiM).

---
# Proposition

Change NixOS default display manager to something else.
- It should be lightweight, user-friendly and up to date.
- Users desiring to still use SLiM could enable it in `configuration.nix`.

Also, a mention in `services.xserver.displayManager.slim.enable` should be added to explain to set `services.xserver.desktopManager.xterm.enable = false;` if SLiM is not starting the desired desktop manager by default.
# Candidates

It is hard to find lightweight, user-friendly and up to date DM, and none of the following candidates feels like a perfect replacement for SLiM (specially regarding being lightweight and the dependencies).  
But they sure bring advantages that are worth to considering.  
The following list is not definitive and if better alternatives exists they should be considered.
## LightDM

[homepage](http://www.freedesktop.org/wiki/Software/LightDM/)

> - Cross-desktop - supports different desktop technologies.
> - Supports different display technologies (X, Mir, ...).
> - Lightweight - low memory usage and fast performance.
> - Guest sessions.
> - Supports remote login (incoming - XDMCP, VNC, outgoing - XDMCP, pluggable).
> - Comprehensive test suite.
> - Low code complexity.

Cons:
- The default greeter we have in nix, `lightdm-gtk-greeter`, has GTK dependencies.
- There are no greeter as lightweight as slim at the [moment](http://www.freedesktop.org/wiki/Software/LightDM/).
## SDDM

[homepage](https://github.com/sddm/sddm)

> SDDM is a modern display manager for X11 and Wayland aiming to be fast, simple and beautiful. It uses modern technologies like QtQuick, which in turn gives the designer the ability to create smooth, animated user interfaces.

Pros:
- support X11 and wayland
- seems easier to customize than LightDM

Cons:
- has Qt dependencies

---

This kind of proposition can easily turn into a debate about personal preferences.  
I hope the goal of this proposition, that is improving usability and being nice with first time NixOS users, is clear enough that we can avoid that.

---

related issue: #4300

---

updates: 
- fixed desktop manager / display manager inversions
- fixed lightdm homepage broken link

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12516
