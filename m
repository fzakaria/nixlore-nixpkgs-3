From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] salt: 2019.2.0 -> 2019.2.4
Date: Sun, 03 May 2020 14:23:40 +0000
Message-ID: <86653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86653
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes CVE-2020-11651 and CVE-2020-11652, see also #85561.

###### Things done
nixpkgs-review failed, I guess `release-20.03` is currently broken. The same patch worked for 19.09 in #86651.
```sh
$ nix-env -f /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs -qaP --xml --out-path --show-trace --meta
error: while querying the derivation named 'lambdabot-5.2':
while evaluating the attribute 'buildInputs' of the derivation 'lambdabot-5.2' at /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'lambdabot-core-5.2' at /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:291:3:
while evaluating 'getOutput' at /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating anonymous function at /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:156:17, called from undefined position:
attribute 'hslogger_1_3_0_0' missing, at /home/sebi/.cache/nixpkgs-review/rev-b5a4c50e31b27a041f992acb3c87aae510fa736d/nixpkgs/pkgs/development/haskell-modules/configuration-common.nix:1215:114
Nothing changed
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86653
base-commit: c0137ebba713c9f7dbb575645ede8128b823be86
