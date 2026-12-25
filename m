From: "assembledev" <assembledev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karakeep: evaluation fails due to insecure pnpm_11_27_0 after #604673
Date: Fri, 25 Dec 2026 15:16:10 +0000
Message-ID: <607252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607252
X-GitHub-Login: assembledev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

Since #604673, karakeep fails to evaluate on nixos-unstable because it depends on pnpm_11_27_0, which is marked as insecure.

This also prevents rebuilding NixOS configurations with services.karakeep.enable = true.


### Steps to reproduce

`nix eval --raw github:NixOS/nixpkgs/cdaea047fcab9e534ffff5011e32872ec500665d#legacyPackages.x86_64-linux.karakeep.drvPath`

### Minimal reproducer

```nix
nix eval --raw github:NixOS/nixpkgs/cdaea047fcab9e534ffff5011e32872ec500665d#legacyPackages.x86_64-linux.karakeep.drvPath
```

### Expected behaviour

Karakeep evaluates successfully.

### Screenshots

_No response_

### Relevant log output

```console
error:
       … while evaluating the attribute 'drvPath'
         at «github:NixOS/nixpkgs/cdaea047fcab9e534ffff5011e32872ec500665d»/lib/customisation.nix:422:13:
          421|             assert condition;
          422|             drv.drvPath;
             |             ^
          423|           outPath =

       … while selecting an attribute
         at «nix-internal»/derivation-internal.nix:50:17:
           49|       outPath = strict.${outputName};
           50|       drvPath = strict.drvPath;
             |                 ^
           51|       type = "derivation";

       … while evaluating derivation 'karakeep-0.36.0'

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'pnpm-11.27.0' in /nix/store/zimbf2mqc7ky8x7z0mj9m8idm3m0pv9s-source/pkgs/development/tools/pnpm/generic.nix:152 because it is marked as insecure
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36.1`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@three, @Scrumplex 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607252
