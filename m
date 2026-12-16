From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kdePackages.qtutilities
Date: Wed, 16 Dec 2026 12:08:36 +0000
Message-ID: <603171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603171
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Attempt to build `kdePackages.qtutilities`:
```bash
$ nix build github:nixos/nixpkgs/fda8e415709baba6e38eb74fe7cca1f47f36ff4a#kdePackages.qtutilities
```
This commit is latest master at time of writing.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357672356

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/vz3kfl1ynabf2vjg4hmq58cilas2p6jd-fix-quick-controls-style-module-name.patch.drv':
         specified: sha256-w4fD73eiDZMy2iZtDykAAdI0GT4/9PptCxbiQPX5ZP4=
            got:    sha256-Sk1ecwlQ69jtEO1rU3oUD9qK2YQ/rPCKzpUg7iROrsk=
error: Cannot build '/nix/store/zkg3y0mxgh6gr3y72n1qvd4q1jrdswf7-qtutilities-6.24.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nrm0r701kvh1abv1x9rrypz3vr673fmd-qtutilities-6.24.0
```

### Additional context

The patch that fails to fetch due to the hash mismatch was introduced in #601889. This also transitively causes `syncthingtray` to fail.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05.20261214.f56b719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.0`
 - nixpkgs: `/nix/store/j0x081m32frlpjixln0layscfc7ivdsy-source`

### Notify maintainers

@doronbehar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603171
