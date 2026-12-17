From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: installation fails with '.../share/applications/nvim.desktop': No such file or directory
Date: Thu, 17 Dec 2026 05:53:53 +0000
Message-ID: <603517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603517
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

I have tried to install Neovim 0.13 on two very different systems, and both failed with the below error:

```
error: Cannot build '/nix/store/yd3lhcxf4c8f22jbmlrrskh08dkv0s0r-neovim-0.13.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/p3rqkrkfjy3biv2hvf8pk58mf9p082jp-neovim-0.13.0
       Last 7 log lines:
       > structuredAttrs is enabled
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > rm: cannot remove '/nix/store/p3rqkrkfjy3biv2hvf8pk58mf9p082jp-neovim-0.13.0/share/applications/nvim.desktop': No such file or directory
       For full logs, run:
         nix log /nix/store/yd3lhcxf4c8f22jbmlrrskh08dkv0s0r-neovim-0.13.0.drv
```

If I inspect the nix store directory, I see only the below file:

```
$ ls -l /nix/store/p3rqkrkfjy3biv2hvf8pk58mf9p082jp-neovim-0.13.0/share/applications/
lrwxrwxrwx - nixbld1 17 Dec 18:43  org.neovim.nvim.desktop -> /nix/store/vyp1nlnfaqnnpafsqzapmv0d1rjqncc7-neovim-unwrapped-0.13.0/share/applications/org.neovim.nvim.desktop
```

### Steps to reproduce

In NixOS config:

```
  programs.neovim = {
    package = pkgs-unstable.neovim-unwrapped;
  };

```

### Minimal reproducer

```nix

```

### Expected behaviour

Package installs and is usable.

### Screenshots

_No response_

### Relevant log output

```console
$ nix log /nix/store/yd3lhcxf4c8f22jbmlrrskh08dkv0s0r-neovim-0.13.0.drv
structuredAttrs is enabled
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
rm: cannot remove '/nix/store/p3rqkrkfjy3biv2hvf8pk58mf9p082jp-neovim-0.13.0/share/applications/nvim.desktop': No such file or directory
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.64, NixOS, 26.05 (Yarara), 26.05.20261120.ab5c18f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/qv140gjrmx7v3w48iy8v5f16p11zjxa1-source`

### Notify maintainers

@GaetanLepage
@PerchunPak
@khaneliman
@mrcjkb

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
GitHub: https://github.com/NixOS/nixpkgs/issues/603517
