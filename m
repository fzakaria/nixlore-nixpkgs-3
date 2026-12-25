From: "hbakardzhiev" <hbakardzhiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.construct-classes
Date: Fri, 25 Dec 2026 21:55:14 +0000
Message-ID: <607412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607412
X-GitHub-Login: hbakardzhiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225215514.TEAOHTRnFC5FbDUb7C-EDDS7ZP6kk34NNh00tbblIR8@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce
```nix
nix-build -E 'let
  nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c6886d43ba48ee635b6fdd0959ce725b4d72efd2.tar.gz";
  pkgs = import nixpkgs { config = {}; overlays = []; };
in pkgs.python3Packages.construct-classes'
```
or just build ```python3Packages.construct-classes.```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358629108

### Relevant log output
```console
Build of 'xk36c54nc4afv9ydmibsxy07xprrf7bj-python3.14-construct-classes-0.2.3.drv' failed: permanent failure

ERROR Unmet dependencies (checked against /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14):
	flit_core<4,>=3.4
		wanted: <4,>=3.4
		found: 4.2.0
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261211.5845f98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7npqrvf0kbvfkfy9qlyfxg436bp1yg7x-source`

### Notify maintainers

@prusnak

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607412
