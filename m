From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pycairo: fix build with Python 3.6
Date: Sat, 01 Apr 2017 02:56:15 +0000
Message-ID: <24522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24522
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses #24501.

###### Motivation for this change
pycairo was not building using Python 3.6

###### Things done
Apply the same patch as for Python 3.5 so that this builds correctly.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24522
base-commit: a41668f4412b75b65d65a46d352552546488c3c7
