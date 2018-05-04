From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] Sage on nixos
Date: Fri, 04 May 2018 17:19:06 +0000
Message-ID: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The current sage package rebuilds all its dependencies with its own build system. Thats a mess:

- It takes a long time
- Its basically 50% luck it works at all. Probably lots of failing tests too, I never tried.
- Its hard to patch
- It has to re-invent some nixpkgs features to patch the build system
- Its hard to integrate with other sofware (own python etc.)
- Its big

So this PR builds all the dependencies with nix instead. All the tests are passing.

It depends on (and includes) #39555, ~#39405~, ~#38794~ (without tests), ~#38787~ and the ~mpfr update in staging~. #39405 is responsible for most of the diff.

~It is not quite ready to merge yet, because it updates to sage 8.2.rc4 (last rc) which is not released yet and I still need to fix some FIXMEs, do some TODOs, document patches and remove redundant dependencies.~

I'm creating this WIP PR because 8.2 is about to be released and I don't want anybody else wasting time updating sage.

Testing this will take a lot of rebuilding because of the mpfr update (stdenv) and the python patch. ~**If you want to review, your time is probably best spend waiting until I'm finished**~. If you want to give feedback already, that is of course welcome.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39981
base-commit: 9137f83880a209b9e2e308b1a27486026e8aac4f
