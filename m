From: "Tehnix" <Tehnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] PHP: Specify CXXFLAGS for macOS, fixes #31059
Date: Tue, 07 Nov 2017 05:58:17 +0000
Message-ID: <31348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31348
X-GitHub-Login: Tehnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
macOS currently fails to build PHP because of wrong C compiler, as per #31059. Adding a `CXXFLAGS = "-std=c++11"` fixes this.

I'm currently waiting on nix to clone down locally so I can test using sandbox etc.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31348
base-commit: 6fb8bac12f6a65ceaaf68a914b1b12b0b7d1c8f2
