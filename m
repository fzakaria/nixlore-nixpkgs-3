From: "kindaro" <kindaro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zlib headers are not linked in ~/.nix-profile/include.
Date: Fri, 27 Jul 2018 07:06:10 +0000
Message-ID: <44144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44144
X-GitHub-Login: kindaro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I wanted to build from source [`digest`][1], a Haskell package that depends on the usual `zlib` system library. I used `cabal` executable installed via `nix-env` _(from `cabal-install` package)_. I also installed `zlib` in the same fashion, which made the headers and binary library objects available somewhere in `/nix/store`.

As advised in [NixOS wiki][2], I set `export CPATH=~/.nix-profile/include; export LIBRARY_PATH=~/.nix-profile/lib`, but nevertheless `cabal` errored out:

    % cd ~/code/haskell-src/digest
    % cabal new-build
    Build profile: -w ghc-8.2.2 -O1
    In order, the following will be built (use -v for more details):
     - digest-0.0.1.2 (lib:digest) (configuration changed)
    Configuring digest-0.0.1.2...
    cabal: Missing dependency on a foreign library:
    * Missing (or bad) header file: zlib.h
    This problem can usually be solved by installing the system package that
    provides this library (you may need the "-dev" version). If the library is
    already installed but in a non-standard location then you can use the flags
    --extra-include-dirs= and --extra-lib-dirs= to specify where it is.If the
    library file does exist, it may contain errors that are caught by the C
    compiler at the preprocessing stage. In this case you can re-run configure
    with the verbosity flag -v3 to see the error messages.
    If the header file does exist, it may contain errors that are caught by the C
    compiler at the preprocessing stage. In this case you can re-run configure
    with the verbosity flag -v3 to see the error messages.

I dug in and discovered that there is no directory `~/.nix-profile/include` at all. I created it and manually simlinked `zlib` headers in. _(To be specific, there are two headers in `zlib`: `zlib.h` & `zconf.h`, and I linked both of them.)_ It solved the problem.

I wonder if these headers could be put in place by default.

### Steps to reproduce

Install `ghc`, `cabal-install`, `zlib`. Download the source for `digest`. Enter the `digest` source directory and say `cabal new-build`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56-1-lts, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.09pre137268.63a865c403c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


[1]: https://hackage.haskell.org/package/digest
[2]: https://nixos.wiki/wiki/Nix_vs._Linux_Standard_Base

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44144
