From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell jni package needs cpphs on MacOS
Date: Tue, 29 Nov 2016 19:50:55 +0000
Message-ID: <20800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20800
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apart from the issue with accessing the JVM (see https://github.com/NixOS/nixpkgs/issues/20669), the Haskell `jni` package also needs cpphs to build on MacOS. 

Based on https://github.com/tweag/inline-java/issues/1, I figured out the flags that need changing:

```
configureFlags = [..., "--with-cpphs=${self.cpphs}/bin/cpphs" "--ghc-option=-cpp" "--ghc-option=-pgmPcpphs" "--ghc-option=-optP--cpp"]
libraryToolDepends = [ self.cpphs ];
doHaddock = false;
```

I had to turn Haddock off because it also tries to use the C preprocessor, and I didn't know how to tell it to use cpphs.

I'd submit a pull request, but I don't understand how to make these changes in the current Haskell package architecture.

### Steps to reproduce

Compile `haskellPackages.jni` on MacOS (with a fix for the JVM issue from #20669).

## Technical details

* System: OS X 10.11.6
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: 17.03pre96372.ff1c76e

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20800
