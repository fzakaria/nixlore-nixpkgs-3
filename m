From: "ndrooo" <ndrooo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: waypaper: pyproject version mismatch (2.8 v. 2.7)
Date: Fri, 01 Jan 2027 20:36:56 +0000
Message-ID: <610275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/610275
X-GitHub-Login: ndrooo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Building with the waypaper package on NixOS unstable I receive the following error:
```
> Executing pythonMetadataCheckPhase
> The 'waypaper' derivation has version '2.8' but .dist-info/METADATA specifies version '2.7'.
> This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
> Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Steps to reproduce

Add `waypaper` to packages and build on NixOS unstable.

### Minimal reproducer

```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/9f7010269eefd1e43fd08daf66e9dea5ebbd33b0.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.waypaper'
```

### Expected behaviour

waypaper builds successfully.

### Screenshots

_No response_

### Relevant log output

```console
> Executing pythonMetadataCheckPhase
> The 'waypaper' derivation has version '2.8' but .dist-info/METADATA specifies version '2.7'.
> This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
> Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation's version.
```

### Additional context

It appears that in nixpkgs the [version is set to 2.8](https://github.com/NixOS/nixpkgs/blob/11059ad89cac3bcc4be50a035eeceb52e0545eec/pkgs/by-name/wa/waypaper/package.nix#L13) but the rev [points to 17f60b](https://github.com/NixOS/nixpkgs/blob/11059ad89cac3bcc4be50a035eeceb52e0545eec/pkgs/by-name/wa/waypaper/package.nix#L19) and [at that revision the version is still 2.7 in the Python code](https://github.com/anufrievroman/waypaper/blob/17f60be4c6abc5ab9c5d4837d930015661ccdd3d/waypaper/__main__.py#L19). AFAICT [this commit](https://github.com/NixOS/nixpkgs/commit/cc368c6adc589bcffdbd75f388ba5bc06926b6f2) probably needed to update to or beyond [commit ec07144](https://github.com/anufrievroman/waypaper/commit/ec071446188c05ced48bf40258b2b6bdaf3bb88f). Maybe just worth updating to 2.9 at this point? Doesn't look like this was updated recently so perhaps the enforcement changed?

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.58, NixOS, 27.05 (Axolotl), 27.05.20261231.11059ad`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6+1`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/6nwzgfvznah5rg192x0hnl5ykchdgi59-source`

### Notify maintainers

@Prince213 @TotalChaos05 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/610275
