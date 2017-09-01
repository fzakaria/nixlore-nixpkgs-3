From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use impureEnvVars
Date: Fri, 01 Sep 2017 10:43:37 +0000
Message-ID: <28816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28816
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to propagate `http_proxy` environment variable from the calling user environment to the builder environment.
Unfortunately, in the builder environment, I'm not able to get back this variable.

### Steps to reproduce
I run
```
export IMPURE=iop; nix-build -E 'with import <nixpkgs>{}; stdenv.mkDerivation {name="impure"; phases=["buildPhase"]; impureEnvVars=["IMPURE"]; buildPhase="env | grep IMPURE";}'
```
I get the following output
```
these derivations will be built:
  /nix/store/dmyqgk19r871adr4a29q3cjkxrbgwkdz-impure.drv
building path(s) ‘/nix/store/gqhbrlw9hjp6mm77zg5rmb6044xq4dby-impure’
building
impureEnvVars=IMPURE
buildPhase=env | grep IMPURE
builder for ‘/nix/store/dmyqgk19r871adr4a29q3cjkxrbgwkdz-impure.drv’ failed to produce output path ‘/nix/store/gqhbrlw9hjp6mm77zg5rmb6044xq4dby-impure’
error: build of ‘/nix/store/dmyqgk19r871adr4a29q3cjkxrbgwkdz-impure.drv’ failed
```
where I would expect to see `IMPURE=iop` in the builder env.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
1.11.8 and 1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
17.09pre-git
nixpkgs commitID f7ae955bc2d6ab74ff396f2be14e42a712dba61c
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28816
