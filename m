From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] CodiMD: init at 1.2.0, add module & test
Date: Fri, 14 Sep 2018 16:17:33 +0000
Message-ID: <46655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46655
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds the collaborative markdown editor [CodiMD](https://github.com/hackmdio/codimd), which is the OpenSource version of HackMD. For available features see https://demo.codimd.org/features.

###### Things done
CodiMD uses a [vendored/forked](https://github.com/hackmdio/CodeMirror) version of CodeMirror as its editor, which is manually packaged in `codimd/CodeMirror/`.

For now I included an [open PR](https://github.com/hackmdio/codimd/pull/940) as a patch, so that the service works properly. The module exposes all currently available options and generates a json config which is passed to the CodiMD service.

The test consists of two subtest, one for sqlite and the other for postgres.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46655
base-commit: 3c57887f64cfa9c8e1eca8979a587566fd4eec25
