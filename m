From: "Arzumify" <Arzumify@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/sd-image: sd-image profile should not include base.nix
Date: Mon, 28 Dec 2026 14:54:22 +0000
Message-ID: <608522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608522
X-GitHub-Login: Arzumify
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228145422.CXWeE82OiSd50SZ0lrZquFeVzWjqotKmhkdufrlqA60@z>

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Currently `sd-image-aarch64.nix` (and relatives) includes the `base.nix` profile, which may not necessarily be desirable. Many minimalist embedded systems may instead include the `minimal.nix` profile instead, and including `base.nix` conflicts with `perlless.nix` due to the inclusion of `w3m` in the closure.

### Steps to reproduce

1. Build a NixOS configuration including `sd-image-aarch64.nix`
2. `base.nix` is included

### Expected behaviour

`base.nix` not included in closure, perhaps by separating out profiles into `sd-image-aarch64-base` and `sd-image-aarch64` to maintain backwards compatibility

### Screenshots

https://github.com/user-attachments/assets/112da746-b1eb-498e-a407-523600295c61

https://github.com/user-attachments/assets/ce9c229a-3f7d-4cc8-b824-21b7d189e198

### Relevant log output
```console

```
### Additional context

I can make a PR of my proposed fix pretty easily.

This is a necro of https://github.com/NixOS/nixpkgs/issues/108049, but the issue is so old that stalebot doesn't seem to exist anymore...
This would also fix https://github.com/NixOS/nixpkgs/issues/562666.

### System metadata

N/A

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608522
