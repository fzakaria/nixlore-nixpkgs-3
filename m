From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texlive: don't remove luatex from packages that require it.
Date: Wed, 10 Jan 2018 13:43:53 +0000
Message-ID: <33698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33698
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #31482.

###### Motivation for this change

Leaving other dependencies that we patch out into other collections, but keeping luatex since it is needed by at least `texlive-scripts` which is part of `collection-basic` (which is foundation of many other collections).

I'm not sure why it was not included in the first place--if it was closure size it appears that is not a significant concern, see https://github.com/NixOS/nixpkgs/issues/32661#issuecomment-351804524 for some numbers.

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

PS I wish we had a place to dump things like Nix expressions that test "ensure this MWE still builds" or something.  Soon, hopefully! :)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33698
base-commit: 990ff97c6d82eb27486ec8dc3e9dbc453da88aa8
