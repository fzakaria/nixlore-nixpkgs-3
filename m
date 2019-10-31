From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tpm2-pkcs11: init at 1.0.1
Date: Thu, 31 Oct 2019 17:15:17 +0000
Message-ID: <72374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72374
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the TPM2 PKCS11 module as a Nix package.

It has a default target, which is the PKCS11 shared library (with the `rpath` correctly set to include all other required shared libraries). In addition to that, the `bin` target (selected by default for instance with `nix-shell -p`) makes the `tpm2_ptool` Python application for management available. Together with #72029 and this [setup guide](https://github.com/tpm2-software/tpm2-pkcs11/blob/master/docs/INITIALIZING.md), usage is pretty straightforward.

###### Motivation for this change
I'd like to use my TPM2 chip as a generic Smartcard. This, for instance, enables storing SSH keys on a hardware device, which can improve security drastically.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

@lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72374
base-commit: 06fb4faffde6542ac9f73aff9b04b1fd2a11cc09
