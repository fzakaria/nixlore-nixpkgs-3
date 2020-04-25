From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] khal: standardize derivation
Date: Sat, 25 Apr 2020 10:39:14 +0000
Message-ID: <85993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85993
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

A few days ago, when updating all of my packages, I encountered build errors for khal / vdirsyncer mostly due to failing tests. When quickly patching an overlay to fix that, I noticed a few bad things in khal's `default.nix`:

1. `pkgs` is an argument to the derivation. This is not good because:
    - It's harder to change an input used inside `khal` such as `pkgs.vdirsyncer`. You have to use:
```nix
khal = super.khal.override {
  pkgs = pkgs // {
    vdirsyncer = vdirsyncer.override { ... };
  };
}
```
   * I _think_ that If you override another derivation via another overlay, that doesn't apply to what passed to that `pkgs` argument.
2. There's a `with python3.pkgs;` at the top - which makes it hard to derive python deps and non python deps (readability).
3. `pkgs.vdirsyncer` was used in `propagatedBuildInputs`. This is bad because:
   -  it is required only for tests and although used frequently together along with khal, it isn't strictly required by it to run.
   - It increases closure size if somebody uses `vdirsyncerStable`.

Now, on master (without this PR) the tests don't fail but I strongly think this change is beneficial, for general maintainability and conformism with other unwritten conventions in Nixpkgs.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85993
base-commit: 1d3fbaac004f30478c8784ffc21adce941219d13
