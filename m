From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] grub: enable copyKernels by default
Date: Fri, 06 Sep 2019 06:32:57 +0000
Message-ID: <68187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68187
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using filesystems such as ZFS, grub tries to directly access the
root drive to get the kernel. NixOS uses lots of hardlinks and grub
can have a problem reading that, resulting in messages such as:

  Error: external pointer tables not supported
  Error: you need to load the kernel first.

To avoid this issue, copy the kernel to /boot by default. This is how
it's done in gummiboot and probably other bootloaders.

Signed-off-by: William Casarin <jb55@jb55.com>

###### Motivation for this change

My system broke, I want to prevent that from happening to other people.

Fixes #60902

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @spinus @CMCDragonkai @alyssais @spacekookie @fadenb @caadar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68187
base-commit: 57b66eb3f2a0e824c48759f2729370b1b9fd7660
