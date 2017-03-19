From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nvidia x11 fixes
Date: Sun, 19 Mar 2017 02:34:16 +0000
Message-ID: <24045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24045
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A couple of errors happen:
1. when `$bin` is unset
2. when `libsOnly` is specified, /and/ the kernel fails to patch -- `libsOnly` isn't honoted

###### Things done

- [x] Tested using sandboxing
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
GitHub: https://github.com/NixOS/nixpkgs/pull/24045
base-commit: 0f4d515834ca8639daeab1982341d465e5778118
