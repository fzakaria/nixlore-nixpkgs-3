From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] beam: tooling upgrade (rebar3, hex2nix, relx, etc)
Date: Mon, 11 Sep 2017 08:06:13 +0000
Message-ID: <29227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29227
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change upgrades all Beam tooling to the newest versions and:
- makes the tooling depend on explicit non-automatically generated Hex packages => this makes upgrading hex-packages.nix to no longer break tooling necessary to do the upgrade at cost of minimal duplication;
- since buildRebar3 depends on rebar3 port compiler package (pc), make it into an explicit manually defined package;
- redo rebar3 hermeticity patch to make it smaller and more robust;
- upgrade hex-pm-registry-snapshot;
- adds @gleber to CODEOWNERs for beam-related packages.

Part of #11748 

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS)
- [x] Tested using sandboxing (option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

CC @ankhers @ericbmerritt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29227
base-commit: 77294205ac81810f333e25da2eb876d348fd7edc
