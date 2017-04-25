From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_custom does not compile linux with parallelism
Date: Tue, 25 Apr 2017 12:20:49 +0000
Message-ID: <25208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25208
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Despite of `nix.buildCores` being set to `16` or `0`, kernel make is run with `-j1` explicitly when a custom linux kernel is specified.

### Steps to reproduce

Set

```
  boot.kernelPackages = pkgs.linuxPackages_custom {
    version = "4.11.0-rc8";
    src = pkgs.fetchurl {
      url = "mirror://kernel/linux/kernel/v4.x/testing/linux-4.11-rc8.tar.xz";
      sha256 = "acda201845186cb347b036f23f9bea4990f03f4f604e3bf30837284d99567348";
    };
    configfile = /etc/nixos/kernel.config;
  };

  nix.maxJobs = 16;
  nix.buildCores = 0;
```

and run `sudo nixos-rebuild switch`. Observe the `make -j` being run.

## Technical details

* System: 17.09pre105622.f0fac3b578 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.8

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25208
