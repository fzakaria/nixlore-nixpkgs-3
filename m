From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC] refactor creation/usage of wallpapers in the x11 module
Date: Sun, 21 May 2017 19:48:57 +0000
Message-ID: <25978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Note

I decided to open an issue to discuss at first as I'm not entirely sure about the change and it might take some time to work on, so I'd like to have some conversation before that :-)

## Description

### Current Status

It's possible to enable background image support based on the `feh` package (https://github.com/NixOS/nixpkgs/blob/852813689a335399e30f83e0659666f3e312716e/nixos/modules/services/x11/desktop-managers/default.nix#L34). However this is coupled to the desktop managers which are optional (right now I only use `sddm` with `XMonad` in my setup). Therefore I thought about segregating the `bgSupport` from the desktopManagers.

### Idea

Due to the fact that this only affects the `displayManager` configuration (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/desktop-managers/default.nix#L84) it shouldn't be a problem to move the `bgSupport` option to the displayManager.

In the end it might look like this:

``` nix
{
  # ...
  windowManager = {
    # window foo
  };

  displayManager = {
    sddm.enable = true; # whatever
    bgSupport = true; # allow backgrounds
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25978
