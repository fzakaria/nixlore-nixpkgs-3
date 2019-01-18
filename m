From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exfat-nofuse: backport unbreak for 4.18 and 4.20
Date: Fri, 18 Jan 2019 00:00:24 +0000
Message-ID: <54228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54228
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eac67258437d5c128b12b724a6a7ee5ac15999a5)

###### Motivation for this change

backport of #53696 to fix #53678

This builds fine, but I found no way of actually testing this as even `mount-exfat` used exfat-fuse, even after a `modprobe exfat`. Any ideas, @makefu? (`exfat` is not in my sytem profile, but `exfat-utils` is)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
- [x] rebuilt system on this commit of nixpkgs using `nixos-rebuild switch`

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54228
base-commit: fa3dd53be846f6b401c6302553d275bb953a485b
