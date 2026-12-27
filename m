From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia: image suddenly glitched
Date: Sun, 27 Dec 2026 08:15:18 +0000
Message-ID: <607952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607952
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

I had chrome open (with 1164 tabs) and one youtube video playing and testing other apps and suddenly the image glitched. It was still updated, i could play videos and move the cursor, but the image looked like very low color depth, like 8 colors.

### Steps to reproduce

1. Use computer

### Expected behaviour

Stable system without such issues

### Screenshots

https://github.com/user-attachments/assets/74dc1c90-2c82-4f4f-b3e2-97c3a63792fd
https://github.com/user-attachments/assets/5cff5a4d-1bed-4900-b6c5-e8c1dcc81d7e
https://github.com/user-attachments/assets/330afb61-4881-4b9e-acf6-07604a6c7e1c

### Relevant log output
```console
dmesg:

[Sun Dec 27 08:51:36 2026] NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
[Sun Dec 27 08:51:36 2026] NVRM: nvAssertOkFailedNoLog: Assertion failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from pReuseMappingDb->pMapCb(pReuseMappingDb->pGlobalCtx, pAllocCtx, range, cachingFlags, &token, _reusemappingdbAddMappingCallback) @ mapping_reuse.c:273
[Sun Dec 27 08:51:36 2026] NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
[Sun Dec 27 08:51:48 2026] NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
[Sun Dec 27 08:51:48 2026] NVRM: nvAssertOkFailedNoLog: Assertion failed: Out of memory [NV_ERR_NO_MEMORY] (0x00000051) returned from pReuseMappingDb->pMapCb(pReuseMappingDb->pGlobalCtx, pAllocCtx, range, cachingFlags, &token, _reusemappingdbAddMappingCallback) @ mapping_reuse.c:273
[Sun Dec 27 08:51:48 2026] NVRM: dmaAllocMapping_GM107: can't alloc VA space for mapping.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.3221.1fbe61b5b277`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"agenix, home-manager-26.11.tar.gz, nixos-26.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/store/hb5z3q8kr5yz1j4vjyc6y4w04c8icq3n-nixos-26.11/nixos`

### Notify maintainers

@Kiskae @edwtjo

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607952
