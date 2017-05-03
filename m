From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env and nixpkgs/config.nix matches no derivations
Date: Wed, 03 May 2017 06:35:42 +0000
Message-ID: <25474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25474
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
$ cat .config/nixpkgs/config.nix 
# nix-env -i all

with import <nixpkgs> {};

{
    allowUnfree = true;
    
    all = with pkgs; buildEnv {
        name = "all";
        paths = [
            vlc     
        ];
    };
}
```
### Steps to reproduce
```
$ nix-env -i all
error: selector â€˜allâ€™ matches no derivations

$ nix-env -Q -iA nixos.all
error: attribute â€˜allâ€™ in selection path â€˜nixos.allâ€™ not found

$ nix-env -Q -iA all
error: attribute â€˜allâ€™ in selection path â€˜allâ€™ not found

$ nix-env -Q -iA nixpkgs.all
error: attribute â€˜nixpkgsâ€™ in selection path â€˜nixpkgs.allâ€™ not found
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
$ nixos-version
17.03.1082.4aab5c5798 (Gorilla)

$ nix-env --version
nix-env (Nix) 1.11.8

$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03.1082.4aab5c5798"

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25474
