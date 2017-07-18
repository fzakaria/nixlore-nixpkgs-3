From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE plasma broken on master
Date: Tue, 18 Jul 2017 02:10:36 +0000
Message-ID: <27461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27461
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
KDE is broken with various things not found.
You do get logged in but can only see taskbar and cannot start any applications.

Reverting to https://github.com/NixOS/nixpkgs/commit/f93050e509ff9df866f5f53343fbd8967ac8144d makes the problem go away, so I'm assuming https://github.com/NixOS/nixpkgs/commit/0eb4f6fd2547442d8c51f73d4fe11225951ee663 broke something but I'm not clear on what.

See attached log [kde-attachment.txt](https://github.com/NixOS/nixpkgs/files/1154464/kde-attachment.txt)

### Steps to reproduce
In configuration.nix:
```
displayManager.sddm = {
  enable = true;
  autoLogin = {
   enable = true;
    user = "adisbladis";
  };
};
desktopManager.plasma5.enable = true;
```
`nixos-rebuild switch && reboot`

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
`17.09.git.f93050e509 (Hummingbird)`

* Nix version: (run `nix-env --version`)
`nix-env (Nix) 1.11.12`

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
`"17.09.git.1d78df2729"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
`build-use-sandbox = false`

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27461
