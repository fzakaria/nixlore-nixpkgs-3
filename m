From: "jamesog" <jamesog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: age-plugin-se: Can't run on macOS 15
Date: Mon, 28 Dec 2026 15:38:06 +0000
Message-ID: <608541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608541
X-GitHub-Login: jamesog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Installing age-plugin-se from nixpkgs-unstable on macOS 15 gives a binary that can't run:
```
% age-plugin-se
dyld[1891]: Library not loaded: /usr/lib/swift/libswift_DarwinFoundation2.dylib
  Referenced from: <4BB00371-5C4F-3476-8CB0-897174BE3ACF> /nix/store/kyh3gbi7l7ykwvmhbg53a208vvs4apyx-age-plugin-se-0.3.0/bin/age-plugin-se (built for macOS 26.0 which is newer than running OS)
  Reason: tried: '/usr/lib/swift/libswift_DarwinFoundation2.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/usr/lib/swift/libswift_DarwinFoundation2.dylib' (no such file), '/usr/lib/swift/libswift_DarwinFoundation2.dylib' (no such file, not in dyld cache)
zsh: abort      age-plugin-se
```
### Steps to reproduce

As above. Install age-plugin-se on macOS 15.

### Expected behaviour

The binary should load and run.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.8.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/1byxdfk3i53id4677wbz7482k2xv0wsn-source`

### Are you using nix-darwin?

No, I am not using nix-darwin.

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608541
