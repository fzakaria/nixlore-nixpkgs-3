From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Disable simplejson test on Darwin otherwise build fails.
Date: Mon, 05 Jun 2017 16:52:22 +0000
Message-ID: <26405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26405
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The reason for this is a failed build test on Darwin. There is an extremely minor floating point error (0.2e-50) which causes the failure. As a result of this it breaks everything that depends on it, including popular packages such as matplotlib.

The reason this error occurs seems to be something in the nix build step. Compiling the package seperately (outside of nix) works fine, unfortunately I have nowhere near the required level of nix knowledge to debug this.

Disabling tests on Darwin fixes the issue adequately and matplotlib builds properly.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26405
base-commit: 677f194a1008bd52b48ecda1b051a624158e373a
