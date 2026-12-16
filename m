From: "baodrate" <baodrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty: xdg-open should be overrideable at runtime
Date: Wed, 16 Dec 2026 14:50:43 +0000
Message-ID: <603227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603227
X-GitHub-Login: baodrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

alacritty's `postPatch` hard-codes the full `xdg-open` store path: https://github.com/NixOS/nixpkgs/blob/ccb80d7b4b3c9209618b720d9f532cb83cb658f4/pkgs/by-name/al/alacritty/package.nix#L97-L100

b5526585c2de (`treewide: inject xdg-open into wrappers as $PATH suffix`) is related:

> For such as a trivial relationship it should be possible for users to override xdg-open with something else in their PATH.

but it only affects packages which already add `xdg-utils` to `PATH` in the program wrapper. 



### Steps to reproduce

n/a

### Minimal reproducer

```nix

```

### Expected behaviour

the first `xdg-open` in the user's environment should be used by default. the current `xdg-open` could still be provided by a default in PATH (e.g. with `makeBinaryWrapper`)

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Alacritty does have a configuration option to override the command executed, but it would be nicer to have it work by default without manual configuration if the user already has xdg-open overridden, like most other packages which use `xdg-utils`

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

@R-VdP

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603227
