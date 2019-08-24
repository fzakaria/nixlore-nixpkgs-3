From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssb-patchwork: 3.14.1 -> 3.16.2
Date: Sat, 24 Aug 2019 13:00:52 +0000
Message-ID: <67388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67388
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

- Updating patchwork to 3.16.2.
- Renaming the binary to `ssb-patchwork` to prevent naming collision
  with graphviz's `patchwork`.

Note: I renamed the package binary to prevent a naming collision with graphviz. This is a pretty standard thing to do. As a matter of fact, both the [archlinux AUR package](https://aur.archlinux.org/packages/ssb-patchwork/) and the [debian official .deb release](https://github.com/ssbc/patchwork/releases/download/v3.16.2/ssb-patchwork_3.16.2_amd64.deb) are doing that.

I missed that during my last review, my bad @flokli :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @thedavidmeister @flokli

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67388
base-commit: d9cf3ee80f73bf54cc1c227c7eb9383dffd1ba08
