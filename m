From: "mythmon" <mythmon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Keyboard doesn't work in Slim login manager
Date: Wed, 01 Feb 2017 20:40:45 +0000
Message-ID: <22352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22352
X-GitHub-Login: mythmon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Keyboard does not work in Slim using commit 82bcfef109ecf58ac1503e4cab15ae53dd524f4b or after. I determined that commit using git bisect. The one right before it works fine.

### Steps to reproduce

Using the below `configuration.nix` and 82bcfef109, run `nixos-rebuild build-vm` and run the VM. When the VM gets to a log in screen, typing in the login box doesn't work. On my laptop I also can't switch to another VT using ctrl+alt+F2. I'm not sure how to do that in the VM.

### configuration.nix
```nix
{
  services.xserver = {
    enable = true;
    displayManager.slim.enable = true;
  };
}
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
  ```
  $ nixos-version
  17.03.git.58dcda6 (Gorilla)
  ```
* Nix version: (run `nix-env --version`)
  ```
  $ nix-env --version
  nix-env (Nix) 1.11.6
  ```
* Nixpkgs version:
  ```
  $ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
  "17.03pre99759.f66d782"
  ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22352
