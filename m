From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "python: XStatic-Bootstrap: 3.3.7.1 -> 4.1.3.1"
Date: Tue, 10 Mar 2020 22:18:47 +0000
Message-ID: <82287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82287
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
xstatic-bootstrap was bumped in #71893
This broke bepasty, because bepasty currently depends on xstatic-bootstrap < 4.
bepasty is the only package in nixpkgs that depends on xstatic-bootstrap.

There is an upstream issue [here](https://github.com/bepasty/bepasty-server/issues/183), but I don't think anyone is working on this right now.

Assuming this will get merged, it will also need a backport to 20.03.

In that case, it's also relevant to ZHF aka #80379.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @Lassulus (you use this, right?)
cc @FRidh (you committed this)
cc @ThomasWaldmann (upstream, will this change any time soon?)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82287
base-commit: 7f1b6576b586100715f917f07a7bc4a40e8d86be
