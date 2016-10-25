From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos: fix kernel override logic
Date: Tue, 25 Oct 2016 12:55:43 +0000
Message-ID: <19855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19855
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Unfortunately, after [patch](https://github.com/NixOS/nixpkgs/commit/da36847d925058fd86f027b64cc712c57be11ad8) for pull request #15095 was applied, kernel derivation build parameters override logic was broken. For example, [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/testing/minimal-kernel.nix#L16) code will not work anymore. So, neither `configurePhase`, nor `postUnpack`, nor any other parameter can be overriden or set anymore. This disables any changes to kernel build logic from user-side without patching the `nixpkgs` sources.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This patch will provide new logic for kernel build parameter override process. Also it fixes the `minimal-kernel.nix` to fit the new logic.

---

/cc @cstrahan

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19855
base-commit: 76b696d7dbdc3b43adcaa7c794e7a90a71127be8
