From: "imxyy1soope1" <imxyy1soope1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mautrix-telegram
Date: Sat, 26 Dec 2026 02:06:37 +0000
Message-ID: <607473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607473
X-GitHub-Login: imxyy1soope1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Run `NIXPKGS_ALLOW_INSECURE=1 nix build github:NixOS/nixpkgs/6303457f2fb12eb269851596f8f82b0a5997de1d#mautrix-telegram --impure`
2. Wait for `pythonMetadataCheckPhase`
3. The build fails because `.dist-info/METADATA` has version `0.15.3+dev.unknown`, while the derivation version is `0.15.3`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358261701

### Relevant log output

```console
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
The 'mautrix-telegram' derivation has version '0.15.3' but .dist-info/METADATA specifies version '0.15.3+dev.unknown'.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

Upstream `setup.py` gets the version from `mautrix_telegram/get_version.py`, which reads git tags and revision. Source tarball has no `.git` directory so it produces `0.15.3+dev.unknown`:

- `git_tag = None`
- `git_revision = "unknown"`
- version = `0.15.3+dev.unknown`

The newly enabled `pythonMetadataCheckPhase` now rejects this mismatch.

A possible fix is to patch `git_tag` in `get_version.py` during `postPatch`:

```nix
postPatch = ''
  substituteInPlace mautrix_telegram/get_version.py \
    --replace-fail 'git_tag = None' 'git_tag = "v${finalAttrs.version}"'
'';
```

This makes both the wheel and .dist-info/METADATA report 0.15.3.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261224.cdaea04`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/yjyzlba60d73wrg63794s7d9x4pxhm1k-source`



### Notify maintainers

@nyanloutre @NickCao 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607473
