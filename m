From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnum4: disable tests
Date: Mon, 25 Apr 2016 16:52:48 +0000
Message-ID: <14982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14982
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get gnum4 on Linux (CentOS) due to some failing unit tests, possibly related to locales. Unfortunately it's challenging to debug because gnum4 appears in the stdenv and so changing its definition requires a very lengthy rebuild. Frustratingly, the tests do pass once it can be build in a normal stdenv; it seems that it's only in the initial build (when the stdenv is bootstrapping itself) that the tests fail.

I noticed that we've disabled tests on a number of platforms, so it doesn't seem like there's a huge amount of opposition to disabling the test suite.
###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-sandbox true` or [nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14982
base-commit: a6f7e0a8a26d17c01a62ae64f7d648e7ab3760f3
