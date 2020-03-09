From: "millerjason" <millerjason@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vim_configurable: fix default gui for darwin
Date: Mon, 09 Mar 2020 01:29:11 +0000
Message-ID: <82097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82097
X-GitHub-Login: millerjason
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR closes https://github.com/NixOS/nixpkgs/issues/47452 which has been an open issue since 2018.

Presently a unaltered compile of `vim_configurable` under Darwin will generate the following error on recent versions OS versions (in my case 10.15):
```
mbyte.c:123:12: fatal error: 'gdk/gdkx.h' file not found
#  include <gdk/gdkx.h>
           ^~~~~~~~~~~~
1 error generated.
```
The "gtk2", "auto", or "athena" GUIs are supported under Darwin and those build cleanly.  There may be ways to make GTK3 work again, but I could not find any progress on that approach for this longstanding bug.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82097
base-commit: 8dddd8a07f3694cdc21abe884ca7ac52d2b01a17
