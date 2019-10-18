From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] automake-1.15: deterministic date in generated documentation
Date: Fri, 18 Oct 2019 14:24:31 +0000
Message-ID: <71346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71346
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

automake 1.15 uses a bundled version of help2man from 2012 that does not support the SOURCE_DATE_EPOCH environment variable.

This means that the build date is included in the generated documentation, breaking reproducibility (see [here](https://r13y.com/diff/b94fd7955d40c4c683ebdc478c6045c15d1a2fa0cda08a5d9a2c3c9e9a454e26-2bf7ad8328298572ef7734d64c08e95f76cfe50f65b38e926fa9453f80df5ae5.html), [here](https://r13y.com/diff/bc8250b71af07c56a9198b9cfd5bb6e7ed7b5478685e5154ceeb145bee02f8e4-1cbd0c1c6c75d0fac0b508e8a11b0990d4ac020330d68ff18a5bd27fec403a4d.html), and [here](https://r13y.com/diff/0d4e607291a05046ca200b5e739dd2457e54d9f3b727f0bac86cdd18d695c4ab-b79d65f6133170cd16e358650412921103a8276afe7de68adc422c7acc393f97.html)).

This change adds the `SOURCE_DATE_EPOCH` support from the current `help2man` to the version bundled in automake 1.15.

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
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71346
base-commit: 33a3c279b324474f4e8a0bb458f3610082fb28fa
