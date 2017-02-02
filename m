From: "aatxe" <aatxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Thu, 02 Feb 2017 19:09:24 +0000
Message-ID: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381
X-GitHub-Login: aatxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've tried setting up Xmonad on NixOS 16.09 using xmonad-contrib. However, I am unable to get it to compile anything using xmonad-contrib libraries (say `import XMonad.Hooks.ManageDocks`). The compilation always fails saying that the import couldn't be found, which seems like it's unable to find xmonad-contrib for whatever reason. I imagine I'm just missing something here (because it seems many other people have this working), but I can't find any resources about what might be wrong here. In addition to the configuration, I've tried to install `xmonad-contrib` separately with `nix-env` to no avail.

### Steps to reproduce

The relevant portion of my configuration file looks like:
```
  services.xserver.windowManager.xmonad = {
    enable = true;
    enableContribAndExtras = true;
    extraPackages = haskellPackages: with haskellPackages; [
      haskellPackages.xmonad-contrib
      haskellPackages.xmonad-extras
    ];
  }
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22381
