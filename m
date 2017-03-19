From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make gem config overridable by version
Date: Sun, 19 Mar 2017 21:40:52 +0000
Message-ID: <24080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24080
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the ruby gem tzinfo exists in two different versions/branches which are both maintained.
the 0.3.xx branch does not contain the file `lib/tzinfo/zoneinfo_data_source.rb` referenced by nixpkgs, only 1.x does.

Ref: https://github.com/tzinfo/tzinfo/tree/0.3/lib/tzinfo

Extract from pkgs/development/ruby-modules/gem-config/default.nix:
```
  tzinfo = attrs: {
    dontBuild = false;
    postPatch = ''
      substituteInPlace lib/tzinfo/zoneinfo_data_source.rb \
        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
    '';
  };
 ```
I fixed it by overwriting tzinfo (again!) but this is not a good solution :/
```
env = pkgs.bundlerEnv {
      name = "foo_env";
      gemfile  = ./Gemfile;
      lockfile = ./Gemfile.lock;
      gemset   = ./gemset.nix;
      gemConfig = pkgs.defaultGemConfig // { tzinfo = attrs: {dontBuild = false;}; };
      inherit ruby;
   };
```
cc @zimbatm 🍰
### Steps to reproduce

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24080
