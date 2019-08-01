From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Improve sequoia package expression
Date: Thu, 01 Aug 2019 13:28:15 +0000
Message-ID: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As discussed at #65475, these are the changes I performed on the existing sequoia package:

- Use `make check` and `make install` as `checkPhase` and `installPhase`, respectively.
- Add the package to the `pythonPackages`' attribute set.
- Make the python support an easily overrideable with the `pythonSupport` argument.
- Rename sequoia-tool -> sequoia since we provide now the whole ecosystem which includes:
  * ffi bindings to Python and C
  * zsh and bash completion for `sq` and `sqv` executables.
- Meta:
  * Use a string as the homepage URL (plain URLs are deprecated).
  * Change description of package to fit upstream and current installed files.
  - Use `make check` and `make install` as `checkPhase` and `installPhase`, respectively.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @minijackson .

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65724
base-commit: 6490f9c740092e61ab5fe3e73a71f665b82cd78a
