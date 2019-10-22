From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] installer: use sddm in plasma5
Date: Tue, 22 Oct 2019 04:43:24 +0000
Message-ID: <71622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71622
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Slim is abandoned and won't work with wayland.
It's in our best interest to use the display-manager
that makes most sense for Plasma5, sddm.

We've already moved on from it being default in #30890
and the graphical.nix profile, which the virtualbox profile uses,
has sddm anyway.

---

It would also be a good idea, for 20.03, to decide if we want to remove slim entirely.

###### Additional context
What we have going on with "profiles" here is rather messy.
See https://github.com/NixOS/nixpkgs/issues/47256, currently the virtualbox appliance has a `demo` user with a default password, while we've added the `nixos` user.
I would resolve this but it seems like a hassle, and with https://github.com/NixOS/nixpkgs/pull/49821 they're now actually documented, which I believe wasn't the best decision because these profiles are working as nixos internals. So now they're like a public API, while being sub-optimal.
So for the foreseeable future I won't contribute a change consolidating this. I'd prefer to keep the installation configuration separate, and something the user cannot leverage publicly.
It already contains dangerous configuration
* https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix#L17

and manually documenting is tedious. Unlike options, there's no generated documentation from values and such. Having something like an `mkProfile` which has some of the benefits of options would be helpful. That and not having scattered `imports`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/71622
base-commit: 9addfc003fb1df07bc77c278399655b50b19400a
