From: "bradparker" <bradparker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haddock API (as dep of GHCJS) fails to build on unstable channel
Date: Sat, 13 Jan 2018 02:47:39 +0000
Message-ID: <33815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33815
X-GitHub-Login: bradparker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Haddock API, (as dep of GHCJS) fails to build on unstable channel with linker error. Can't find `tinfo`.

Succeeds on the `nixos-17.09` channel.

Relevant log lines:

```
Preprocessing test suite 'spec' for haddock-api-2.18.1..
Building test suite 'spec' for haddock-api-2.18.1..
Linking dist/build/spec/spec ...
/nix/store/wxn5gn8amxm1w0ikcx4gbs8a17wvss4j-binutils-2.28.1/bin/ld.gold: error: cannot find -ltinfo
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)
builder for ‘/nix/store/ki40120vd11bxbz192ya5340yymiqff3-haddock-api-2.18.1.drv’ failed with exit code 1
```

### Steps to reproduce

```
$ nix-channel --add nixpkgs https://nixos.org/channels/nixos-unstable
$ nix-channel --update
$ nix-shell -p "haskell.packages.ghcjs.ghc"
```

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.0-1-amd64, PureOS GNU/Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
# This channel is the now working version, was "unstable" previously
 - channels(brad): `"nixpkgs-17.09.2683.360089b3521"`
 - nixpkgs: `/home/brad/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33815
