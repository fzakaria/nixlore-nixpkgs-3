From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] black: make available as application
Date: Wed, 29 Apr 2020 23:53:32 +0000
Message-ID: <86365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86365
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make Black available as application, but keep it as a lib, too, because some software in NixPkgs imports it as a module. (At least [`python3Packages.pyls-black`](https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable&query=python%5Cd%5CdPackages%5C.pyls-black%24) 0.4.4 imports it [in `pyls_black/plugin.py`](https://github.com/rupert/pyls-black/blob/v0.4.4/pyls_black/plugin.py#L3).)

###### Motivation for this change

Primary use of this Python package is as an application (CLI tool `black`).

As far as I can see, [Black's documentation](https://black.readthedocs.io/) doesn't even mention the possibility to import it as a module. But it [does warn](https://black.readthedocs.io/en/stable/reference/reference_summary.html) that the exposed internals "are subject to change."

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

----

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:
- black

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86365
base-commit: 8e4e6fcf9dc9a1568cd83c33310bcc899c733a39
