From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt48: match whitespace in context of patch to better apply on @dtzWill's tree and maybe future nixpkgs too
Date: Wed, 29 Nov 2017 14:17:56 +0000
Message-ID: <32173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32173
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch may work as-is but silently does the wrong thing in my build,
eventually failing with make complaining about tabs vs spaces
due to the added line being inserted in the wrong place :(.

On a whim/hunch I tried fixing the use of tabs in the patch
to match the context and it seems to do the right thing.

###### Motivation for this change

Maybe tabs were originally used in the patch but overzealous whitespace git settings interfered along the way? Dunno.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32173
base-commit: 0e4edca60331e7ccea4ef27da4b25e85470ec8cc
