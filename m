From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: slow fixup for symlink-heavy packages
Date: Sun, 20 Dec 2026 15:38:40 +0000
Message-ID: <605092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605092
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When fiddling around with `papirus-icon-theme`, I noticed that the build took several minutes, despite the package essentially only copying files from the source. When digging around, I found out that the majority of the time is spent in the fixup phase dealing with symlinks. Two of the default `postFixupHooks` start processes for every symlink:

- `no-broken-symlinks.sh` runs `dirname`, `readlink` per symlink (and `realpath` for relative links):

  https://github.com/NixOS/nixpkgs/blob/7cf2ae90400cfc5aaaabf3a17620ca7cceb096bf/pkgs/build-support/setup-hooks/no-broken-symlinks.sh#L36-L74

- `make-symlinks-relative.sh` runs `sh -c 'readlink …'` per symlink, including the ones it then skips:

  https://github.com/NixOS/nixpkgs/blob/7cf2ae90400cfc5aaaabf3a17620ca7cceb096bf/pkgs/build-support/setup-hooks/make-symlinks-relative.sh#L18-L34

This is probably negligible for most packages, but it dominates the build for simple symlink-heavy packages (like icon themes).

### Steps to reproduce

 When disabling the hooks (`dontCheckForBrokenSymlinks` and `dontRewriteSymlinks`), the fixup phase takes only 25 sec instead of 7min 19 sec (~377s spent in `no-broken-symlinks` and 64s in `make-symlinks-relative`).
```bash
nix build --impure --no-link --expr 'with import <nixpkgs> {}; papirus-icon-theme.overrideAttrs {
  forceRebuild = 1;
  # dontCheckForBrokenSymlinks = true; dontRewriteSymlinks = true;
}'
```
For the same reason, `tela-icon-theme` disabled the broken-symlink check in the past: #425592 (took ~1h).

### Minimal reproducer
```nix

```
### Expected behaviour

Checking for broken symlinks should be fast even if there are quite a few of them. Of course, disabling the checks for affected packages would be an option, but keeping the hooks seems quite worthwhile, since they caught upstream mistakes in the past (see: #391218, #380447, #381612).

Having an implementation of the hooks that batches more of the work would be cool, and it seems like in principle such checks could be very fast.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@NixOS/stdenv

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605092
