From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell sparkle package fails to build with Gradle error
Date: Tue, 29 Nov 2016 23:01:01 +0000
Message-ID: <20802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20802
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

First, `haskellPackages.sparkle` failed with `gradle: command not found`.  I fixed this by adding `gradle` as a build tool:

```
sparkle = overrideCabal super.sparkle (drv: {
  libraryToolDepends = [ pkgs.gradle ];
});
```

After that, it fails with an error from Gradle:

```
FAILURE: Build failed with an exception.

* What went wrong:
Failed to load native library 'libnative-platform.so' for Linux amd64.

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output.
```

Confusingly, `gradle build` seems to work correctly when launched manually from a clone of the `sparkle` repo, so this is probably something to do with the Nix build environment. I tried running `gradle` with `--stacktrace` and `--debug --info` by editing the `Setup.hs` file, but that didn't change the output.

### Steps to reproduce

Build `sparkle` after adding `gradle` to Sparkle's `libraryToolDepends`:

    nix-shell -p haskellPackages.sparkle

## Technical details

* System: 17.03pre92039.adfcc2d (Gorilla)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 17.03pre92039.adfcc2d

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20802
