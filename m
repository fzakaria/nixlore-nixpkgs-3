From: "mogria" <mogria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot configure keyboard layout in X before logging into gnome-shell.
Date: Fri, 17 Feb 2017 09:38:20 +0000
Message-ID: <22895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22895
X-GitHub-Login: mogria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When i first boot my NixOS or i'm logging out of my account and trying to login again I get the default keyboard layout instead of my configured one (German (Switzerland)).

After I login tough i get the correct keyboard layout (I configured it in the gnome settings again), so I think the X configuration doesn't apply correctly.

After login I can also use `setxkbdmap ch` to get the correct keyboard layout, but setting `  services.xserver.layout = "ch";` doesn't seem to work.

### Steps to reproduce

I'm using the following configuration for my graphical interface:
https://github.com/mogria/nixos-config/blob/master/graphical.nix#L4
```
  services.xserver.enable = true;
  services.xserver.layout = "ch";
  services.xserver.xkbVariant = "quertz";
  services.xserver.xkbModel = "pc104";
  services.xserver.xkbOptions = "terminate:ctrl_alt_bksp, eurosign:e";

  # Enable the GNOME Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3 = {
    enable = true;
  };
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`16.09.1698.2da8a5d (Flounder)`
* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.6`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"16.09.1698.2da8a5d"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22895
