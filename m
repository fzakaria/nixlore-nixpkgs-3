From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix the vmWithBootloader attribute of nixos
Date: Sat, 20 Jul 2019 06:05:54 +0000
Message-ID: <65133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65133
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you can test it with:

`nix-build ./nixos/ -A vmWithBootLoader --arg configuration '{ virtualisation.qemu.diskInterface = "virtio"; }' && ./result/bin/run-nixos-vm`

###### Motivation for this change
boot order was broken in https://github.com/NixOS/nixpkgs/commit/f148c5c4a1ffa353836bfd18a94d457acf83bd36 and the `vmWithBootloader` ceased to boot

###### Things done
tested `vmWithBootloader` on `virtio`, `scsi`  and `ide` `diskInterface` values

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65133
base-commit: 0fd243baff3fbcfa2db1e560299db0a0a078933d
