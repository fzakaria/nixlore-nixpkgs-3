From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kexectools: fix build for i386
Date: Thu, 12 Sep 2019 12:01:05 +0000
Message-ID: <68549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68549
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`appimage-run` cannot be built on master because of the errors below.
```
kexec/arch/i386/kexec-x86.c:39:22: error: 'multiboot2_x86_probe' undeclared here (not in a function); did you mean 'multiboot_x86_probe'?
  { "multiboot2-x86", multiboot2_x86_probe, multiboot2_x86_load,
                      ^~~~~~~~~~~~~~~~~~~~
                      multiboot_x86_probe
kexec/arch/i386/kexec-x86.c:39:44: error: 'multiboot2_x86_load' undeclared here (not in a function); did you mean 'multiboot_x86_load'?
  { "multiboot2-x86", multiboot2_x86_probe, multiboot2_x86_load,
                                            ^~~~~~~~~~~~~~~~~~~
                                            multiboot_x86_load
kexec/arch/i386/kexec-x86.c:40:4: error: 'multiboot2_x86_usage' undeclared here (not in a function); did you mean 'multiboot_x86_usage'?
    multiboot2_x86_usage },
    ^~~~~~~~~~~~~~~~~~~~
    multiboot_x86_usage
```The errors were caused by `kexectools` version 2.0.20 which puts the definitions in the wrong place.

This errors should be fixed in the upstream but a patch to put the definitions in the right place and clean up `Makefile` should be added for now.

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68549
base-commit: 987627859acd7f7de97f07c7e66d8088c09562a6
