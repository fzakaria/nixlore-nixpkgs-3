From: "shlendakh" <shlendakh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bitwarden-directory-connector-cli: native module missing at runtime on x86_64-linux
Date: Sun, 27 Dec 2026 19:17:14 +0000
Message-ID: <608176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608176
X-GitHub-Login: shlendakh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Describe the bug

`bitwarden-directory-connector-cli` version `2026.6.1` builds successfully, but fails immediately at runtime because the native Node.js addon `dc_native.linux-x64-gnu.node` is absent from the package. This affects the CLI before it connects to LDAP or Bitwarden/Vaultwarden. I discovered it after couple of days after upgrading NixOS from 26.05 to 26.11 (and connector from 2026.4.0 to 2026.6.1)

### Steps to reproduce

On `x86_64-linux`, with nixpkgs revision `a70507a5bf7d2cf17e49402ec3da4471a4d2867d`:
```console
$ nix run github:NixOS/nixpkgs/a70507a5bf7d2cf17e49402ec3da4471a4d2867d#bitwarden-directory-connector-cli -- --help
Error: Cannot find module '/nix/store/...-bitwarden-directory-connector-cli-2026.6.1/bin/dc_native.linux-x64-gnu.node'
  code: 'MODULE_NOT_FOUND'
```
Expected: the CLI prints its help and exits successfully.

Actual: Node.js exits with `MODULE_NOT_FOUND`. The same failure was observed on two machines.

### Expected behaviour

The CLI prints its help and exits successfully

### Screenshots

https://github.com/user-attachments/assets/efbb6e7f-0c18-4ce9-bf19-563179443358

### Relevant log output
```console
Dec 27 18:02:43 rydz systemd[1]: Starting Sync Authentik LDAP groups to Vaultwarden...
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: node:internal/modules/cjs/loader:1564
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:   const err = new Error(message);
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:               ^
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: Error: Cannot find module '/nix/store/wgppfldawvvxbvchrgprhbdcr4zg443k-bitwarden-directory-connector-cli-2026.6.1/bin/dc_native.linux-x64-gnu.node'
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: Require stack:
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: - /nix/store/wgppfldawvvxbvchrgprhbdcr4zg443k-bitwarden-directory-connector-cli-2026.6.1/bin/dc_native.linux-x64-gnu.node
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at Module._resolveFilename (node:internal/modules/cjs/loader:1564:15)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at wrapResolveFilename (node:internal/modules/cjs/loader:1118:27)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at defaultResolveImplForCJSLoading (node:internal/modules/cjs/loader:1142:10)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at resolveForCJSWithHooks (node:internal/modules/cjs/loader:1169:12)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at Module._load (node:internal/modules/cjs/loader:1341:5)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at wrapModuleLoad (node:internal/modules/cjs/loader:261:19)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at Module.require (node:internal/modules/cjs/loader:1674:12)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at require (node:internal/modules/helpers:157:16)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at 80594 (file:///nix/store/wgppfldawvvxbvchrgprhbdcr4zg443k-bitwarden-directory-connector-cli-2026.6.1/libexec/bitwarden-directory-connector/build-cli/bwdc.js:964708:17)
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     at __webpack_require__ (file:///nix/store/wgppfldawvvxbvchrgprhbdcr4zg443k-bitwarden-directory-connector-cli-2026.6.1/libexec/bitwarden-directory-connector/build-cli/bwdc.js:964826:41) {
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:   code: 'MODULE_NOT_FOUND',
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:   requireStack: [
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:     '/nix/store/wgppfldawvvxbvchrgprhbdcr4zg443k-bitwarden-directory-connector-cli-2026.6.1/bin/dc_native.linux-x64-gnu.node'
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]:   ]
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: }
Dec 27 18:02:44 rydz vaultwarden-directory-connector-pre-start[2165205]: Node.js v24.22.3
Dec 27 18:02:45 rydz systemd[1]: vaultwarden-directory-connector.service: Control process exited, code=exited, status=1/FAILURE
Dec 27 18:02:45 rydz systemd[1]: vaultwarden-directory-connector.service: Failed with result 'exit-code'.
Dec 27 18:02:45 rydz systemd[1]: Failed to start Sync Authentik LDAP groups to Vaultwarden.
Dec 27 18:02:45 rydz systemd[1]: vaultwarden-directory-connector.service: Consumed 1.331s CPU time over 1.271s wall clock time, 319.5M memory peak.
```
### Additional context

The package's CLI build runs `build:cli:prod` and copies `build-cli`, `native`, and `node_modules`, but the resulting package contains no `dc_native.linux-x64-gnu.node`. The bundled native shim resolves that file relative to the CLI entry point in `bin`. Bitwarden's CLI documentation also specifies that the executable and native module must be in the same directory.

A local override that builds `native` with `npm run build:release` and installs the resulting `.node` file into `$out/bin` allowed `bitwarden-directory-connector-cli --help` to run on x86_64-linux. A build-time smoke test invoking the installed CLI with `--help` passed with this override, using a temporary data directory. Moving the Cargo target directory out of `native/` before installation kept build artifacts out of the result; the resulting package was 782 MiB on the test host. Full LDAP and organization synchronization were not tested as part of this verification.

### System metadata

First machine:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/nvgzls726jz24w1w0rzlsrzzczdvcwla-nixos-25.11.8107.1073dad219cb/nixos`

Second machine:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.50, NixOS, 26.11 (Zokor), 26.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/2vv4ab6i3cg6ld5qkbzkwjjiyxixssvi-nixos-26.05pre944744.ec7c70d12ce2/nixos`

### Notify maintainers

@Silver-Golden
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
GitHub: https://github.com/NixOS/nixpkgs/issues/608176
