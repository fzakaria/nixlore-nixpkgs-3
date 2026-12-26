From: "Levizor" <Levizor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lsd: fails to install shell completions
Date: Sat, 26 Dec 2026 18:02:20 +0000
Message-ID: <607714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607714
X-GitHub-Login: Levizor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

`pkgs.lsd` no longer installs shell completions after the Rust/Cargo 1.100 update.

Cargo 1.100 changed its build directory layout from `target/<profile>/build/<pkg>-<hash>/out/` to `target/<profile>/build/<pkg>/<unit-hash>/out/`, so `$releaseDir/build/lsd-*/out/*` no longer matches. Because `installShellCompletion` silently skips non-matching globs, the build stays green while dropping all shell completions.

### Steps to reproduce

`ls -la $(nix build --no-link --print-out-paths nixpkgs#lsd)/share/`

Only man/ is present; bash-completion/, fish/, and zsh/ are missing.

### Minimal reproducer
```nix
nix build --no-link --print-out-paths nixpkgs#lsd
```
### Expected behaviour

`share/bash-completion/completions/lsd.bash`, `share/fish/vendor_completions.d/lsd.fish`, and `share/zsh/site-functions/_lsd` are installed.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source`

### Notify maintainers

@zowoq @SuperSandro2000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607714
