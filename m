From: "karljs" <karljs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cabal2nix` build fails on clean install
Date: Sat, 11 Aug 2018 20:23:37 +0000
Message-ID: <44915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44915
X-GitHub-Login: karljs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Brand new installation of nix, unstable channel, cabal2nix which is required to work with any of the Haskell infrastructure, fails to build.

### Steps to reproduce

On a fresh installation of nix, run:
    
    nix-env -i cabal2nix

Receive error:

```
Setup: Encountered missing dependencies:
hpack >=0.29.6
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-30-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(karl): `"nixpkgs-18.09pre148461.bf1b50cbc8f"`
 - nixpkgs: `/home/karl/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44915
