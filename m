From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unigine-valley: init at 1.0-1
Date: Sun, 23 Oct 2016 20:37:03 +0000
Message-ID: <19813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19813
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add Unigine Valley GPU benchmarking application. Provides one executable, `valley`, which starts the launcher (from which you can configure graphics settings before beginning the benchmark).
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Sandboxing tested by setting `nix.useSandbox = true` and running `nix-shell -I nixpkgs=. -p unigine-valley --run valley` in a local checkout of this branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19813
base-commit: fcc353908c34240b422429d7f46c28c9a51fb3d2
