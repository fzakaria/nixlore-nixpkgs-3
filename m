From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add a callHackage variant that doesn't require all-cabal-hashes
Date: Tue, 25 Dec 2018 17:28:32 +0000
Message-ID: <52848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Because callHackage uses all-cabal-hashes to avoid requiring the user to specify a hash, it does not work for any package versions that have been uploaded after the version of all-cabal-hashes that you happen to have.  In my experience this means that probably greater than half the time `callHackage` doesn't work for me, and I have to fall back to `fetchFromGitHub`.  This is a pretty poor user experience and is also less reliable because github packages can be deleted, but hackage releases cannot.

This function works for any package that has been released on hackage.  I have been using it recently in some of my production projects and it has been working fine.  It would be really nice to have it available in nixpkgs.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52848
base-commit: 3c67a29608d8375983c856d6042e2c9719357a2b
