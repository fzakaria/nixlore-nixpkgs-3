From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] i3blocks: add optional dependencies for scripts
Date: Tue, 30 May 2017 18:48:44 +0000
Message-ID: <26254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26254
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Many of the builtin scripts provided with i3blocks depend on packages not available by default.
This change makes sure that the various scripts can access their own dependencies.

Additionally, an parameter `scripts` has been added to select which scripts to provide the
dependencies of. By default, the dependencies of all defaults will be installed.
To change this behavior override `scripts` with a list of string corresponding to the desired packages.

TODO:

* Provide better interface for selecting scripts.
* Provide better default. (currently: all)
* Don't install undesired scripts.
* Select FreeBSD tools when on FreeBSD

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26254
base-commit: 9cbb69b11a21c4a52d8b71c754c03c2153d8e6b2
