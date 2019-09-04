From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gts: propagate glib
Date: Wed, 04 Sep 2019 04:00:30 +0000
Message-ID: <68084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68084
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

GTS's pkgconfig file contains the following line:
```
Requires: glib-2.0,gthread-2.0,gmodule-2.0
```
This causes some build systems (at least CMake, I'm not sure about autotools) to require `glib` to be available when depending on `gts`. Rather than manually adding a dependency on `glib` alongside each usage of `gts`, I thought it might be a good idea to propagate `glib`. This problem with this is that now `gts` has a reference to `glib.dev`, slightly increasing its closure size. I'm not sure if there are any other packages in nixpkgs that have dealt with this issue.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68084
base-commit: 67def7ca7493c2ece9a080d4c68a32dbb2c7bc3c
