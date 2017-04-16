From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Desktop manager "none" is getting replaced by desktopManager.default
Date: Sun, 16 Apr 2017 17:55:12 +0000
Message-ID: <24958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24958
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm using the SDDM display manager which calls the xsession script with the following parameter ($1): 'none + i3'.

Expected behavior:
- desktop manager: none
- display manager: i3

Actual behavior:
- desktop manager: xterm (desktopManager.default)
- display manager: i3

The bug should be caused by the following file: nixos/modules/services/x11/display-managers/default.nix

**Update:** The following snippet works as intended.

~Unfortunately I don't understand all the Bash hacks but it should be caused by the following code snippet:~
```nix
      # The session type is "<desktop-manager> + <window-manager>", so
      # extract those.
      windowManager="''${sessionType##* + }"
      : ''${windowManager:=${cfg.windowManager.default}}
      desktopManager="''${sessionType% + *}"
      : ''${desktopManager:=${cfg.desktopManager.default}}
```
~This one might be relevant as well:~
```nix
      # Handle being called by SDDM.
      if test "''${1:0:1}" = / ; then eval exec $1 $2 ; fi
```
http://wiki.bash-hackers.org/syntax/pe - This might help understanding the Bash hacks. And can we please better document these hacks?

Additional questions:
  - ~If `"''${1:0:1}"` checks if `/` is the first character of `$1`: This shouldn't be required for SDDM anymore (or should it? - 8a1fcaf5bdde62d316b10d923cae9fb4f1d100b2 that commit is pretty new...).~ (Explained here: #22723)
- The syntax for `$1` is `desktopManager + windowManager` -> can we please use that order in the code?

### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24958
