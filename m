From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tpm2-tools: 3.2.0 -> 4.0
Date: Sun, 27 Oct 2019 10:41:36 +0000
Message-ID: <72072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72072
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update `tpm2-tools` to `4.0`.

Also, this adds the `tpm2-abrmd` (userspace resource manager) to the tool's `LD_LIBRARY_PATH`. Together with the tpm2 module (#72029) this should allow for seamless operation of TPMs, both with the userspace and kernel resource manager.

The check phase requires a running D-Bus so that the applications can connect to a software TPM. Personally I think that this may be possible, but is not worth the effort. Therefore, tests are disabled. The utilities work with my hardware TPM.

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

cc @delroth

@lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72072
base-commit: a04feba65cd0a7c447dc12d9fc6e472ee2358d0c
