From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vdirsyncer: fix build with openssl 1.1
Date: Sun, 25 Aug 2019 14:40:10 +0000
Message-ID: <67445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67445
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Build failed after #22357.

The upstream maintenance situation for vdirsyncer is a bit dire at the moment (see https://github.com/pimutils/vdirsyncer/issues/790 for details).  Therefore we now use @spk's [`fix-build-style` branch](https://github.com/pimutils/vdirsyncer/pull/798), which seems to be best currently maintained version of vdirsyncer.  This branch also includes the two patches from https://github.com/pimutils/vdirsyncer/pull/779, that we used to apply.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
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

###### Notify maintainers

cc @matthiasbeyer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67445
base-commit: e19411ecc0b0e8ba74e253c3e516520eb92a5c75
