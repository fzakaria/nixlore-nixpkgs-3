From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Provide Haproxy with Lua support
Date: Sun, 12 Mar 2017 19:45:16 +0000
Message-ID: <23806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23806
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
At the moment Haproxy is built without the support of external Lua scripts. I managed to build a Haproxy with Lua support with the following config:
```nix
nixpkgs.config.packageOverrides = pkgs : rec {
  haproxy = pkgs.haproxy.overrideDerivation (oldAttrs : {
    buildInputs = oldAttrs.buildInputs ++ [pkgs.lua5_3];
    preConfigure = oldAttrs.preConfigure + ''makeFlags+=" USE_LUA=yes LUA_LIB=${pkgs.lua5_3}/lib LUA_INC=${pkgs.lua5_3}/include"'';
  });
};
```
Is there interest in having Haproxy with Lua support in nixpkgs? If so, I would like to contribute this as it seems like a nice first-starter.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

16.09.1829.c88e67d (Flounder)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.7

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"16.09.1829.c88e67d"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23806
