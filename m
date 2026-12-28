From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zwave-js-server
Date: Mon, 28 Dec 2026 19:39:53 +0000
Message-ID: <608629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608629
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. `nix build --no-link nixpkgs-unstable#zwave-js-server`
2. Observe error in log

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
> const {applyExtends, cjsPlatformShim, Parser, Yargs, processArgv} = require('./build/index.cjs')
       >                                                                     ^
       >
       > ReferenceError: require is not defined in ES module scope, you can use import instead
       >     at file:///build/source/node_modules/yargs/yargs:3:69
       >     at #evaluateSync (node:internal/modules/esm/module_job:702:24)
       >     at ModuleJobSync.runSync (node:internal/modules/esm/module_job:717:43)
       >     at ModuleLoader.importSyncForRequire (node:internal/modules/esm/loader:356:47)
       >     at loadESMFromCJS (node:internal/modules/cjs/loader:1786:24)
       >     at Module._compile (node:internal/modules/cjs/loader:1950:5)
       >     at Object..js (node:internal/modules/cjs/loader:2108:10)
       >     at Module.load (node:internal/modules/cjs/loader:1690:32)
       >     at Module._load (node:internal/modules/cjs/loader:1480:12)
       >     at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
       >
       > Node.js v26.15.1
       >
       > ERROR: `npm run build [...]` failed
       >
       > Here are a few things you can try, depending on the error:
       > 1. Make sure your build script (build) exists
       >   If there is none, set `dontNpmBuild = true`.
       > 2. If the error being thrown is something similar to "error:0308010C:digital envelope routines::unsupported", add `NODE_OPTIONS = "--openssl-legacy-provider"` to your derivation
       >   See https://github.com/webpack/webpack/issues/14532 for more information.
       >
       For full logs, run:
         nix log /nix/store/4z5r6s6pdjcn9cfylcbvhp8krslpks1d-zwave-js-server-3.13.0.drv
```

### Additional context

Module builds and works fine with home-assistant after switching nodejs to 24:

```diff
+    package = pkgs-unstable.zwave-js-server.override {
+      buildNpmPackage = pkgs-unstable.buildNpmPackage.override {
+        nodejs = pkgs-unstable.nodejs_24;
+      };
+    };

```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 26.11 (Zokor), 26.11.20261227.6aa7b2c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - channels(spacecadet): `"nix-unstable"`
 - nixpkgs: `/nix/store/fz4ln015f32x8dikw3wzak1dl15ig66w-source`


### Notify maintainers

@graham33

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608629
