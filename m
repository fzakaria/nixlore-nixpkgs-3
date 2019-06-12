From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix MUST override user locale variables
Date: Wed, 12 Jun 2019 04:39:20 +0000
Message-ID: <63014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63014
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While building source code, compilers and build tools should ALWAYS process each and every source file using the encoding with which the file was written by its authors and released by its maintainers, and NEVER process any of those files with the locale inherited from the end-user when it introduces any discrepancy whatsoever. The proper thing to do is thus to NEVER, EVER heed the user-inherited locale variables `LANG` and `LC_*` — the very idea flies in the face of the determinism aimed at by Nix. Not even in an impure shell should use the user locale, unless explicitly requested — and any discrepancy in encoding should then lead to a prominent warning unless explicitly hushed.

The only imaginable defaults that make any sense for the locale are: `POSIX`, `C.UTF-8`, and `en_US.UTF-8`. The `POSIX` default would impose needless pain for no gain whatsoever in a day where UTF-8 is now a widely accepted and supported standard, so the only sensible and useful defaults are `C.UTF-8` and `en_US.UTF-8`. Between those two, the actual default should be chosen based on which is easiest to deploy in the base Nix environment while breaking the fewest programs. I suspect it's `en_US.UTF-8`.

I was faced with this bug while building with `stack` a haskell program that depended on `language-javascript`, and had a painful debug session until I found how to configure a suitable `shell.nix` for `stack.yaml`. Drilling to root causes led me to find that it's a fundamental bug in all of Nix, Cabal, Hackage and Stack. Remarkably, I fixed the very same issue in Common Lisp, where the build system ASDF assumes that all source code is UTF-8 by default, unless overridden by the library maintainers, and never ever heeding user locale. The switch was slightly painful, hounding maintainers of tens of libraries and actually pulling the switch only a year after warning everyone. The switch should be simpler in Nix, where all software is in the same repository.

See also:
https://www.snoyman.com/blog/2016/12/beware-of-readfile
https://github.com/agda/agda/issues/2922
https://github.com/input-output-hk/cardano-sl/commit/ed8c892ce0273d19a4cef6973d1d9e80257329ef

### Steps to reproduce

```
stack build language-javascript
```

Result:
```
--  While building package language-javascript-0.6.0.12 using:
      /home/fare/.stack/setup-exe-cache/x86_64-linux-nix/Cabal-simple_mPHDZzAJ_2.4.0.1_ghc-8.6.5 --builddir=.stack-work/dist/x86_64-linux-nix/Cabal-2.4.0.1 build --ghc-options " -ddump-hi -ddump-to-file -fdiagnostics-color=always"
    Process exited with code: ExitFailure 1
    Logs have been written to: /home/fare/.stack/global-project/.stack-work/logs/language-javascript-0.6.0.12.log

    Configuring language-javascript-0.6.0.12...
    Preprocessing library for language-javascript-0.6.0.12..
    happy: src/Language/JavaScript/Parser/Grammar7.y: hGetContents: invalid argument (invalid byte sequence)
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.3, NixOS, 19.03.172627.c21f08bfedd (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172866.4649b6ef4b5"`
 - channels(fare): `""`
 - nixpkgs: `/home/fare/src/nixos/nixpkgs`

NB: my nixpkgs was an unmodified nixpkgs-unstable at 61f0936.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63014
