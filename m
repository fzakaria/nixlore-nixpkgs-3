From: "maiksensi" <maiksensi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/36] Move python pluggy to separate module
Date: Wed, 06 Dec 2017 20:05:23 +0000
Message-ID: <32391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32391
X-GitHub-Login: maiksensi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Pytest 3.3.x onward introduces new dependencies. One of them is pluggy. To make possible further changes easier it makes sense to extract it to a separate module.

I hope this is even the correct target branch for this change. I am sorry if not, please let me know and I'll change it as adviced.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`) (as pluggy is not an executable, I manually used a interactive python shell to `import pluggy`.
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32391
base-commit: 9ab584833534cfb94e148b2c88ba932ead00bcdb
