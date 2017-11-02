From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Thu, 02 Nov 2017 19:48:07 +0000
Message-ID: <31149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31149
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postage` is no longer maintained and has been [replaced](https://github.com/workflowproducts/postage#postage-has-been-replaced-with-pgmanage) by the identical `pgmanage`.

I replaced `pkgs.postage` with `pkgs.pgmanage` and renamed the corrersponding NixOS module.

When a user enables the deprecated `services.postage.enable` option the following error will be raised:

    Failed assertions:
    - services.postage is deprecated in favor of pgmanage. They have the same options so just substitute postage for pgmanage.

A new test  `tests.pgmanage` has been added which builds successfully.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31149
base-commit: a41342ba584db4765807492ee4c8bb2c8aa2dcd0
