From: "Debilski" <Debilski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc 7.8.3 from nixpkgs emits readlink and compiler warnings on OS X 10.9.4
Date: Sun, 17 Aug 2014 10:58:29 +0000
Message-ID: <3641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3641
X-GitHub-Login: Debilski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ echo 'main = putStrLn ""' > simple.hs

$ ghc simple.hs
[1 of 1] Compiling Main             ( simple.hs, simple.o )

<no location info>:
    Warning: Couldn't figure out linker information!
             Make sure you're using GNU gcc, or clang
Linking simple ...
readlink: illegal option -- f
usage: readlink [-n] [file ...]

$ readlink $(which ghc)
/nix/store/0fkqnmgp8pyb62mdbj5sx6cyzk4zj75i-ghc-7.8.3-wrapper/bin/ghc

$ ghc --version
The Glorious Glasgow Haskell Compilation System, version 7.8.3
```
The ghc from the binary distribution compiles this without any problems or warnings.

When installing and compiling packages with `nix-env -i`, I’m not seeing any warnings or errors related to this. Am I just using it wrong by running ghc out of nix context?

(\* As per https://github.com/NixOS/nixpkgs/issues/2689 I’ve replaced the haddock executable from nixpkgs with the one from the binary distribution.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3641
