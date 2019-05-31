From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Use cross build packages in extlinux builder when hostPlafrom differs from buildPlatform
Date: Fri, 31 May 2019 16:59:22 +0000
Message-ID: <62318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62318
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When cross building a system configuration using NixOps and `nixpkgs.crossSystem`, the builder for extlinux is run on the target host and not the build system.
The current abstraction places the buildPkgs into the builders path, making the builder fail with unsupported execution formats for things like coreutils.

This change attemts to correct this.
As I am not very experienced with the Nix cross-build setup as a hole, I am not very confident about this change as I don't know the full implications of it.
I apologize in advance for the extra strain this puts on the reviews, I hope we can come to a propper solution in the end.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62318
base-commit: 92c881b6db40dc97551618f35b6d3eae150eafad
