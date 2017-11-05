From: "fahadsadah" <fahadsadah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: fastimport 0.9.4 -> 0.9.6
Date: Sun, 05 Nov 2017 22:13:35 +0000
Message-ID: <31297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31297
X-GitHub-Login: fahadsadah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update fastimport to v0.9.6. This version supports Python 3.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I haven't been able to check this with nox-review as it needs a large rebuild. I've tried, but keep finding packages that don't build with or without the change.

I have read through [every line of code that's been edited](https://github.com/jelmer/python-fastimport/compare/fastimport-0.9.4...fastimport-0.9.6). One bug is fixed, a handful of lines are refactored without any change in meaning, and there are many changes for Python 3 compatibility - but no change in effect/in the API, and without breaking Python 2 compatibility. This upgrade seems fully backwards compatible.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31297
base-commit: 30f6d630f1908d05da1d22aff80c489f3c09652d
