From: "wilfreddenton" <wilfreddenton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpgme-1.11.1 - does not provide gpgme.h header file
Date: Sun, 06 May 2018 19:02:55 +0000
Message-ID: <40039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40039
X-GitHub-Login: wilfreddenton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am working on a Haskell project that uses [`bindings-gpgme`](https://hackage.haskell.org/package/bindings-gpgme). Compiling the project fails with:
```
    Process exited with code: ExitFailure 1
    Logs have been written to: /Users/wilfred/Symbiont/symbiont-node/src/capybara/.stack-work/logs/b
indings-gpgme-0.1.7.log                                                                            

    Configuring bindings-gpgme-0.1.7...
    clang: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
    Cabal-simple_mPHDZzAJ_2.0.1.0_ghc-8.2.2: Missing dependency on a foreign
    library:
    * Missing (or bad) header file: gpgme.h
    * Missing C library: gpgme
    This problem can usually be solved by installing the system package that
    provides this library (you may need the "-dev" version). If the library is
    already installed but in a non-standard location then you can use the flags
    --extra-include-dirs= and --extra-lib-dirs= to specify where it is.
    If the header file does exist, it may contain errors that are caught by the C
    compiler at the preprocessing stage. In this case you can re-run configure
    with the verbosity flag -v3 to see the error messages.
```
From my limited understanding of Nix, header files are stored in `~/.nix-profile/include` and `gpgme.h` is not there.

### Steps to reproduce

1. `nix-env -i gpgme`
2. `ls ~/.nix-profile/include`

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(wilfred): `"nixos-18.03-18.03.132229.7cbf6ca1c84"`
 - channels(root): `"nixpkgs-18.09pre139198.9d0b6b9dfc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40039
