From: "mrkgnao" <mrkgnao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polybar with githubSupport fails because of missing curl header
Date: Sat, 19 Aug 2017 02:49:11 +0000
Message-ID: <28387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28387
X-GitHub-Login: mrkgnao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With `githubSupport = true` in `packageOverrides`, `polybar` fails to find `curl/curlbuild.h`, which I understand does not exist in recent versions of `curl`. See https://github.com/jaagr/polybar/issues/647, which deals with this.

### Steps to reproduce
```nix
{
 # ...
  nixpkgs.config.packageOverrides = pkgs: {
    polybar = pkgs.polybar.override {
      i3GapsSupport = true;
      iwSupport = true;
      mpdSupport = true;
      # uncomment this
      # githubSupport = true;
    };
  };
 # ...
}
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28387
