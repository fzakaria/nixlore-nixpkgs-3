From: "ardek66" <ardek66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/qt5: use correct qtstyleplugins attribute
Date: Thu, 21 Nov 2019 14:44:35 +0000
Message-ID: <73868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73868
X-GitHub-Login: ardek66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaced ``pkgs.qtstyleplugins`` with the new ``pkgs.libsForQt5.qtstyleplugins`` for the ``qt5.style`` configuration option

###### Motivation for this change
The configuration option ``qt5`` was still using ``pkgs.qtstyleplugins`` which resulted in an unknown attribute error.
###### Things done
I have replaced ``pkgs.qtstyleplugins`` with ``pkgs.libsForQt5.qtsyleplugins`` so it compiles.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [X ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73868
base-commit: ad3ef645b0eeae163fee6aae607f265bdb2ae0d8
