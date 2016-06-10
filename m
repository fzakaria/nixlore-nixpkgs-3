From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.bugwarrior : 1.0.2 -> 1.4.0
Date: Fri, 10 Jun 2016 16:56:57 +0000
Message-ID: <16127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16127
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The checks are kept disabled, as bugwarrior has many optional dependencies (for varioust supported services) which are needed for the testsuite to success, but which -- I think -- we don't want in to have by default.

If someone with more knowledge of the python build system can point me to a way of disabling the tests failing due to missing dependencies, I'd be happy to update the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16127
base-commit: da021cdda1f019f9a75982f44bd8c9b748ae947d
