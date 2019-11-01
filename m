From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] waylandpp: 0.2.5 -> 0.2.7, make it split-output package
Date: Fri, 01 Nov 2019 13:12:19 +0000
Message-ID: <72420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72420
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Bigger numbers is better. Multiple output packages are nicer, and better for cross-compilation (although I didn't test cross compilation).

It wasn't possible to upgrade to Waylandpp 0.2.6 because kodi-wayland failed to compile, but this was fixed with [this waylandpp commit](https://github.com/NilsBrause/waylandpp/commit/fef85e50eb39e6c709fb473c17dcd2aa009f0dbe).

Closes #70811

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Result of `nix-review` [1](https://github.com/Mic92/nix-review)

  3 package were build:
- kodi-wayland
  - kodiPlainWayland
  - waylandpp

###### Notify maintainers

That's me.

For the Kodi modifications:

@domenkozar @titanous @edwtjo @peterhoeg @sephalon

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72420
base-commit: 929e67be69d87457e946d8cbc0efcfab4eaf6066
