From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx with nginxModules.lua is broken
Date: Fri, 08 Sep 2017 07:26:58 +0000
Message-ID: <29104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29104
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following derivation is broken on `master` and `nixos-17.09`:

```nix
{ callPackage, nginxModules }:

let stable = import ./pkgs/servers/http/nginx/stable.nix;
in callPackage stable { modules = [ nginxModules.lua ]; }

```
I did some bisecting and traced this back to https://github.com/NixOS/nixpkgs/commit/d7501b986a5d0f5a6ebe020d5f8bbb7c9d65b1ca.





### Steps to reproduce
Save the above derivation as `nginx.nix` in the root of `nixpkgs` and run

```sh
nix-build --no-out-link -E 'with (import ./default.nix {}); pkgs.callPackage ./nginx.nix {}'
```


## Technical details

* System: `17.03.1810.6c8b819c99 (Gorilla)`
* Nix version: `nix-env (Nix) 1.11.14`
* Nixpkgs version: "18.03pre-git"
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29104
