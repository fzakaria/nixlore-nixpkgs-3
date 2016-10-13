From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Generate new R packages [help needed]
Date: Thu, 13 Oct 2016 21:22:02 +0000
Message-ID: <19532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19532
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates are good!

I'm having some trouble:

```
development/r-modules > nix-build test-evaluation.nix --dry-run --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘R-3.2.3-wrapper’ at /archroot/home/siddharthist/code/nixpkgs/pkgs/development/r-modules/wrapper.nix:4:3:
while evaluating ‘optionals’ at /archroot/home/siddharthist/code/nixpkgs/lib/lists.nix:185:21, called from /archroot/home/siddharthist/code/nixpkgs/pkgs/stdenv/generic/default.nix:212:16:
while evaluating ‘chooseDevOutputs’ at /archroot/home/siddharthist/code/nixpkgs/lib/attrsets.nix:463:22, called from /archroot/home/siddharthist/code/nixpkgs/pkgs/stdenv/generic/default.nix:169:22:
while evaluating ‘isDerivation’ at /archroot/home/siddharthist/code/nixpkgs/lib/attrsets.nix:295:18, called from undefined position:
attribute ‘TextoMineR’ missing, at /archroot/home/siddharthist/code/nixpkgs/pkgs/development/r-modules/default.nix:200:18
```

However, if I don't make those changes to `pkgs/development/r-modules/default.nix`, then I get this error:

```
development/r-modules > nix-build test-evaluation.nix --dry-run --show-trace
error: while evaluating the attribute ‘nativeBuildInputs’ of the derivation ‘R-3.2.3-wrapper’ at /archroot/home/siddharthist/code/nixpkgs/pkgs/development/r-modules/wrapper.nix:4:3:
while evaluating ‘optionals’ at /archroot/home/siddharthist/code/nixpkgs/lib/lists.nix:185:21, called from /archroot/home/siddharthist/code/nixpkgs/pkgs/stdenv/generic/default.nix:212:16:
while evaluating ‘chooseDevOutputs’ at /archroot/home/siddharthist/code/nixpkgs/lib/attrsets.nix:463:22, called from /archroot/home/siddharthist/code/nixpkgs/pkgs/stdenv/generic/default.nix:169:22:
while evaluating ‘isDerivation’ at /archroot/home/siddharthist/code/nixpkgs/lib/attrsets.nix:295:18, called from undefined position:
attribute ‘Goslate’ missing, at /archroot/home/siddharthist/code/nixpkgs/pkgs/development/r-modules/default.nix:200:18
```

Any ideas what's going on? 

For context, both of those packages are now missing from CRAN
- https://cran.r-project.org/web/packages/Goslate/
- https://cran.r-project.org/web/packages/TextoMineR/
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19532
base-commit: 13ff831440b7a775f626ceaa47bf663abc83abcd
