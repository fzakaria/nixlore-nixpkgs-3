From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Zstd squashfs kernel
Date: Thu, 27 Dec 2018 14:39:24 +0000
Message-ID: <52967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52967
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
A step to changing squashfs compression to zstd. Main benefit is that zstd compression can be used in CI tests (better than `gzip`). Also, it may be faster to decompress on end-user machines, so potentially better UX.

Inspired by https://discourse.nixos.org/t/install-nixos-on-512-mb-ram/1713/8, depends on https://github.com/NixOS/nixpkgs/pull/52965

cc @Mic92 
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
----
I was able too boot a QEMU machine with zstd squashfs after this change.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52967
base-commit: ee0d575b59e838e0096452746125cbf635aa22ca
