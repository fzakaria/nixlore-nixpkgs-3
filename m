From: "runeksvendsen" <runeksvendsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: double-conversion: Fails to build on OSX
Date: Wed, 12 Oct 2016 22:32:04 +0000
Message-ID: <19497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19497
X-GitHub-Login: runeksvendsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build my server for the first time using nix and stack (using `stack --nix build`). But I get an error saying "Missing C library: stdc++" while building `double-conversion`. I can't find this library in nixpkgs, however, so that's why I'm asking here. Is it a bug in `double-conversion`, or am I doing something wrong?
### Steps to reproduce

```
git clone https://github.com/runeksvendsen/restful-payment-channel-server.git
cd restful-payment-channel-server/
stack --nix build
```
## Technical details

Terminal error log:

```
--  While building package double-conversion-2.0.1.0 using:
      /Users/rune/.stack/setup-exe-cache/x86_64-osx-nix/setup-Simple-Cabal-1.24.0.0-ghc-8.0.1 --builddir=.stack-work/dist/x86_64-osx-nix/Cabal-1.24.0.0 configure --with-ghc=/nix/store/7h5dcdfh1599ff9zmnqxq253x2q56za0-ghc-8.0.1/bin/ghc --with-ghc-pkg=/nix/store/7h5dcdfh1599ff9zmnqxq253x2q56za0-ghc-8.0.1/bin/ghc-pkg --user --package-db=clear --package-db=global --package-db=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/pkgdb --libdir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/lib --bindir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/bin --datadir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/share --libexecdir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/libexec --sysconfdir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/etc --docdir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/doc/double-conversion-2.0.1.0 --htmldir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/doc/double-conversion-2.0.1.0 --haddockdir=/Users/rune/.stack/snapshots/x86_64-osx-nix/lts-7.1/8.0.1/doc/double-conversion-2.0.1.0 --dependency=base=base-4.9.0.0 --dependency=bytestring=bytestring-0.10.8.1 --dependency=ghc-prim=ghc-prim-0.5.0.0 --dependency=integer-gmp=integer-gmp-1.0.0.1 --dependency=text=text-1.2.2.1-5QpmrLQApEZ4Ly9nMHWY0s --extra-include-dirs=/nix/store/7h5dcdfh1599ff9zmnqxq253x2q56za0-ghc-8.0.1/include --extra-include-dirs=/usr/local/include --extra-lib-dirs=/nix/store/7h5dcdfh1599ff9zmnqxq253x2q56za0-ghc-8.0.1/lib --extra-lib-dirs=/usr/local/lib
    Process exited with code: ExitFailure 1
    Logs have been written to: /Users/rune/IdeaProjects/restful-payment-channel-server/.stack-work/logs/double-conversion-2.0.1.0.log

    Configuring double-conversion-2.0.1.0...
    setup-Simple-Cabal-1.24.0.0-ghc-8.0.1: Missing dependency on a foreign
    library:
    * Missing C library: stdc++
    This problem can usually be solved by installing the system package that
    provides this library (you may need the "-dev" version). If the library is
    already installed but in a non-standard location then you can use the flags
    --extra-include-dirs= and --extra-lib-dirs= to specify where it is.
```
- System: OSX 10.11.6
- Nix version: nix-env (Nix) 1.11.4
- Nixpkgs version: 17.03pre93141.e3deccc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19497
