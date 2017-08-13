From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs doesn't follow Xresources settings on nixos-unstable
Date: Sun, 13 Aug 2017 00:54:39 +0000
Message-ID: <28221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28221
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After updating nixos-unstable (and rebooting), Emacs doesn't seem to follow my Xresources settings for turning off the toolbar, menubar etc. Other Xresources settings, such as for setting terminal colours and font do still work.

It doesn't seem like the [nix expression for emacs](https://github.com/NixOS/nixpkgs-channels/blob/abdb58e407d0351894ea1ee32c3484a89f1e53cd/pkgs/applications/editors/emacs/default.nix) has changed between the commits, so I'm a bit stumped. (I was on [nixpkgs a7c8f5e](https://github.com/nixos/nixpkgs/tree/a7c8f5e419ba07711c132bf81baaab0e74862cce) before updating.)

A workaround would be to just disable these in the emacs init file itself (don't know how but pretty sure it's possible).

### Steps to reproduce

1. Install emacs and xrdb, e.g. in `/etc/nixos/configuration.nix`:

```
  environment.systemPackages = with pkgs; [
    emacs
    xorg.xrdb
  ];
```

2. Create a file named `xresources` with the following contents:

``` xresources
emacs.cursorBlink:        off
emacs.menuBar:            off
emacs.toolBar:            off
emacs.verticalScrollBars: off
```

3. In `/etc/nixos/configuration.nix`:

```
  services.xserver.enable = true;
  services.xserver.displayManager.sessionCommands = "xrdb ~/xresources";
```

4. Start an X session and run the command `emacs` from a terminal, and observe that emacs starts, but the cursor blinks, the menu bar is visible, the toolbar is visible and vertical scroll bars are visible, despite all of these being turned off in the `xresources` file. 😞

## Technical details

* System: 17.09.git.abdb58e407 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.09.git.abdb58e407"
* Sandboxing enabled: build-use-sandbox = false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28221
