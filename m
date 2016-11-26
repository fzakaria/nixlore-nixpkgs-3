From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorflow: protobuf-3.0.0-beta-2 not supported for interpreter python3.5m
Date: Sat, 26 Nov 2016 17:25:40 +0000
Message-ID: <20738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20738
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to install `python35Packages.tensorflow`, I get the following error:
```
error: protobuf-3.0.0-beta-2 not supported for interpreter python3.5m
```
### Steps to reproduce

Add the package to `environment.systemPackages` and then `nixos-rebuild switch --upgrade`.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
# nixos-version
17.03pre95306.a24728f (Gorilla)
```
* Nix version: (run `nix-env --version`)
```
# nix-env --version
nix-env (Nix) 1.11.4
```
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
# nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"17.03pre95306.a24728f"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20738
