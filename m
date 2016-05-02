From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE is slow and missing icons in current unstable channel
Date: Mon, 02 May 2016 21:02:26 +0000
Message-ID: <15174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15174
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since updating to 16.09pre82105.7465bcd (Flounder), XFCE takes an additional 10 seconds to initialize and become responsive from the login screen. Additionally, icon paths seem to be missing:
![screenshot - 05022016 - 01 50 55 pm](https://cloud.githubusercontent.com/assets/106511/14967782/0b619dee-106e-11e6-8283-f3030f3b63d5.png)

The slow startup is more annoying than the missing icons, although not having the battery indicator is a bit of a problem.
### Steps to reproduce

`nixos-rebuild switch --upgrade` in the unstable channel
```
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
    };
    desktopManager.xterm.enable = false;
    desktopManager.xfce.enable = true;
  };
```
This same behavior happens on 2 independent laptops that I have both running NixOS.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09pre82105.7465bcd (Flounder)
- Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.2
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09pre82105.7465bcd"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15174
