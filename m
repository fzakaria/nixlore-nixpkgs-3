From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: building go 1.8 fails
Date: Wed, 02 Nov 2016 11:18:03 +0000
Message-ID: <20082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20082
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to build go 1.8 on nixOS. I get the the following error:

https://gist.githubusercontent.com/nhooyr/5449d049f29d3e0ed95e1bf1ef76ebb8/raw/abe8d654a0feb890de47710a77467a1dd5aac193/gistfile1.txt

### Steps to reproduce
1. Add the following to `/etc/nixos/configuration.nix`
```
  nixpkgs.config.packageOverrides = pkgs: with pkgs; {
    go = lib.overrideDerivation go (attrs: rec {
      name = "go-${version}-dev";
      version = "1.8";
      src = fetchgit {
        url = "https://github.com/golang/go";
        rev = "c57a443e8777de0f34444dd512fbcb099e7b3e29";
        sha256 = "14q3fv0k6llca7pldlx6hp28wd85dd5pj04f8wdlf4a42a8sip7f";
        leaveDotGit = true;
      };
      buildInputs = [ pcre git ];
    });
  };
```
2. `nixos-rebuild switch` should give you the error

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03.git.9a4ba2b (Gorilla)
* Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03.git.9a4ba2bM"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20082
