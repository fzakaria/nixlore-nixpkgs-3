From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/18] llvm: remove 3.5, 3.8 and 4
Date: Sat, 18 Jan 2020 18:24:42 +0000
Message-ID: <77989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77989
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In #66528 we're working on an update of glibc to version 2.30.
LLVM versions [3.5](https://hydra.nixos.org/build/110406734/nixlog/1/tail), [3.8](https://hydra.nixos.org/build/110392337/nixlog/1/tail) and [4](https://hydra.nixos.org/build/110386893/nixlog/1/tail) are very much outdated, they don't build any more. There is similar pull request #77985 for removal of old gcc versions, problematic part is `<sys/ustat.h>` header which was removed in 2.28.

All packages which depended on old llvm version are updated and only pure package is now marked broken.

I'm new to Haskell expressions, hope those changes are fine. cc @peti
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77989
base-commit: f65f6338fa7f7d81913a5ab623ebc06e2b698511
