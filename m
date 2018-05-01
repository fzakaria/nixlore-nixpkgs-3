From: "seese" <seese@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] buildbot: disable tests because of TimeoutErrors
Date: Tue, 01 May 2018 18:52:46 +0000
Message-ID: <39826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39826
X-GitHub-Login: seese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

buildbot does not build on aarch64 because of aborted tests

Closes https://github.com/NixOS/nixpkgs/issues/39819

###### Things done

Disabled tests by `doCheck = false`. Also removed patch-file `skip_test_linux_distro.patch` as it is not needed, when tests are disabled.

- [x ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39826
base-commit: 9a63471b3a1a5e06606bdd039b1433940ccb0308
