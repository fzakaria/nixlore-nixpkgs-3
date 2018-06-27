From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] libvmi: init at 0.12
Date: Wed, 27 Jun 2018 22:44:46 +0000
Message-ID: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
With #26162 there already is an attempt to create a nix derivation for libvmi, which seems to have stagnated. This work is based off of this original pull request but resolves merge conflicts and updates the library to its current release, v0.12.

It also adds an option to disable Xen support entirely.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
I'm currently investigating whether it is also possible and makes sense to provide an option for disabling KVM support.
Additionally, for libvmi to work fast on KVM, they provide a patch for QEMU which integrates further debug interfaces. I'll test this patch and try to create another QEMU derivation with the libvmi integrations.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42683
base-commit: d12e7b8d17608bb4415c197eb1c12593cd31b9d2
