From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python314Packages.paddleocr: refuses to use python 3.14
Date: Tue, 15 Dec 2026 00:28:23 +0000
Message-ID: <602586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602586
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

getting a build failure
```
       error: Refusing to evaluate package 'python3.14-paddlepaddle-3.4.0' in /nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source/pkgs/development/python-modules/paddlepaddle/default.nix:163 because it has problems:
       - unsupportedPython (kind "broken"): paddlepaddle-3.4.0 not supported for interpreter python3.14

       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             paddlepaddle.unsupportedPython = "warn"; # or "ignore"
           };
         }
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."PC".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Steps to reproduce

add [python3Packages.paddleocr](https://search.nixos.org/packages?channel=unstable&query=paddleocr#show=python314Packages.paddleocr) which resolves to 3.14

### Minimal reproducer
```nix

```
### Expected behaviour

not break

### Screenshots

_No response_

### Relevant log output
```console
above
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

@happysalada

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602586
