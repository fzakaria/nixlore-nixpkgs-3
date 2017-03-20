From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm has cmake in its runtime closure
Date: Mon, 20 Mar 2017 14:54:03 +0000
Message-ID: <24126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24126
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On NixOS 17.03, the `sddm` in the system configuration with Plasma 5 enabled, has `cmake` and `extra-cmake-modules` in its runtime closure, which causes unnecessary bloat. This is because `nixos/modules/services/x11/desktop-managers/plasma5.nix` has:
```
      services.xserver.displayManager.sddm = {
        theme = "breeze";
        themes = [
          pkgs.extra-cmake-modules # for the setup-hook          
```

`makeQtWrapper` then causes the `share` directories of `cmake` and `extra-cmake-modules` to be added to the `sddm` wrapper script. (Automatically adding everything with a `share` directory to the wrapper seems pretty drastic BTW.)

@ttuegel 

## Technical details

* System: NixOS 17.03.git.5ea3986
* Nix version: 1.12pre5073_1cf4801

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24126
