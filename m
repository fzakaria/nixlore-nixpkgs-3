From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libgnurl: reduce size of closure. Remove unnecessary/old dependencies,
Date: Tue, 12 May 2020 17:02:04 +0000
Message-ID: <87685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87685
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use python3, remove groff, remove nghttp2.

###### Motivation for this change

Reduction of closure size for gnurl and dependent packages

###### Things done

I haven't tested this, but I am the maintainer of the software and I have packaged it for various package managers, actively maintain the pkgsrc port of it.
Note: you might want to test moving the perl dependency to the tests phase (as far as I am aware only running tests requires perl, and if it's not detected some things are skipped), and you might want to add py-impacket to the tests phase as it has been removed in-tree.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87685
base-commit: 71e0a6fb1d06f8f04fe07a8b9c763ded8370f5cc
