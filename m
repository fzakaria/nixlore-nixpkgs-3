From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Fri, 25 Dec 2026 14:33:12 +0000
Message-ID: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225143312.FO1qrw2jh1S76YW0lq_UQZ6LHvi5EIkkI3ubN0xiJQc@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Update to the latest version of nixos-unstable (tested on cdaea047fcab9e534ffff5011e32872ec500665d), and try to install / run the program (eg. `nix-shell -p renpy` and `nix-shell -p renpyMinimal`).

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
error:
...
       … while evaluating derivation 'renpy-8.6.2.26112614'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildInputs' of derivation 'renpy-8.6.2.26112614'
         at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       … while evaluating list element at index 12
...
       … while evaluating derivation 'python3-3.12.16-env'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11
...
       … while calling 'requiredPythonModules'
         at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/development/interpreters/python/python-packages-base.nix:149:5:
          148|   requiredPythonModules =
          149|     drvs:
             |     ^
          150|     let
...
       … while evaluating derivation 'python3.12-aiohappyeyeballs-2.7.1'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11
...
       … while evaluating derivation 'python3.12-furo-2025.12.19'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11
...
       … while evaluating derivation 'python3.12-beautifulsoup4-4.15.0'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11
...
       … while evaluating derivation 'python3.12-sphinx-hook'
         whose name attribute is located at /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/stdenv/generic/make-derivation.nix:651:11
...
       error: Refusing to evaluate package 'python3.12-sphinx-9.2.0' in /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/development/python-modules/sphinx/default.nix:165 because it has problems:
       - unsupportedPython (kind "broken"): sphinx-9.2.0 not supported for interpreter python3.12

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             sphinx.unsupportedPython = "warn"; # or "ignore"
           };
         }
```
### Additional context

I couldn't find a specific hydra build report, so I assume that failing to evaluate prevents a build from being logged.

This appears to be an issue of sphinx getting updated to 9.2.0 in #591501, which bumped the minimum requirement to Python 3.13. This isn't a major issue, but if renpy is gonna be kept in the repository, it should probably get addressed. It appears to be a fairly minor indirect dependency, so maybe we can just disable the hook? Or alternatively get renpy working with Python 3.13?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source`

### Notify maintainers

@ShadowRZ @UlyssesZh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607240
