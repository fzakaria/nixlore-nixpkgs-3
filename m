From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Harmonize Gnome3 Defaults
Date: Mon, 26 Aug 2019 19:00:47 +0000
Message-ID: <67522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67522
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
See commit messages for what was removed and added.

Fixes https://github.com/NixOS/nixpkgs/issues/67310

###### Things to consider in this PR

It seems upstream has moved to Evolution to World so it isn't in core-utilities. We're missing a default email application.

We could either re-add it or swap it for Geary. I'd recommend the latter, and it seems to already be planned
* https://gitlab.gnome.org/GNOME/gnome-build-meta/issues/144

Do we want to remove telepathy from the defaults?
It's runtime optional in gnome-shell, though I think for this to work in NixOS we'd have to use `sessionPath` but it would be limited to the `telepathy` module. We'd then have to disable the functionality in the default apps.

I don't think we should include `gnome-boxes` default. I'm pretty sure it'd bring in some pretty large dependencies, I don't think a default experience needs a virtual machine application.
Though we do need something in the future for remote desktop viewing.

Add `seahorse` default. It was recently added to world
* https://gitlab.gnome.org/GNOME/gnome-build-meta/merge_requests/224

My opinion is that it's a useful application for secrets which are already managed default.

Remove vino
* https://gitlab.gnome.org/GNOME/gnome-build-meta/commit/c802b89a1edc14d4725f89d6b88d38fc609629bc

This might be something to do later, I'm not sure if gnome-shell has it runtime optional.

---

Release notes will be prepared once approval is given.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67522
base-commit: 9db42e19ffad22c7a6f6fd11c38741cebc0a54a6
