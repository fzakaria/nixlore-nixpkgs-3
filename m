From: "iKramp" <iKramp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: gittyup
Date: Mon, 14 Dec 2026 11:28:45 +0000
Message-ID: <602286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602286
X-GitHub-Login: iKramp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214112845.1_08UaDq_iwrfr1NUO-m8BtZ6VpxMtXxa-7viMFk1zc@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Include gittyup in a system configuration

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357427920

### Relevant log output

```console
> -- Checking for module 'libssh2'
       > --   Found libssh2, version 1.11.1
       > CMake Error at cmake/FindPkgLibraries.cmake:17 (message):
       >   could not resolve
       >   /nix/store/1nlgh3gk1lyn59d1zcw71ksp0x2a15ih-libssh2-1.11.1/lib/libssh2.so
       > Call Stack (most recent call first):
       >   dep/libgit2/libgit2/cmake/SelectSSH.cmake:8 (find_pkglibraries)
       >   dep/libgit2/libgit2/src/CMakeLists.txt:46 (include)
       >
       > 
       > -- Configuring incomplete, errors occurred!
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 27.05 (Axolotl), 27.05.20261209.a349d4b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos, nixpkgs-stable-25.11"`
 - nixpkgs: `/nix/store/agx186f1zsr1bwdq57bf1mcz1x4nr7x7-source`

### Notify maintainers

@FliegendeWurst 
@phijor 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/602286
