From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pythonPackages.entrance: init at 1.1.10 (and janus init at 0.4.0)
Date: Tue, 17 Sep 2019 12:20:10 +0000
Message-ID: <68957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68957
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Support the [entrance](https://github.com/ensoft/entrance) Python package. 

Note:

 - **This requires PRs [#68226](https://github.com/NixOS/nixpkgs/pull/68226) and [#68321](https://github.com/NixOS/nixpkgs/pull/68321) to be merged before this will work correctly.**
 - This also brings in the [janus](https://github.com/aio-libs/janus) Python package, since it's a dependency.
 - The `entrance` Python package can be installed in a "lean" default mode with minimal dependencies, or a "with-router-features" mode that adds functionality but also some fairly heavy dependencies. These are exposed as two derivations.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The package's [sample applications](https://github.com/ensoft/entrance/tree/master/samples) have been run, on both NixOS and macOS, exercising both the "lean" and "with-router-features" options.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68957
base-commit: 98ddcfe794b28a1fa89d544f9efa3783b7835a0f
