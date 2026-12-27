From: "freekvh" <freekvh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: proton-vpn
Date: Sun, 27 Dec 2026 08:08:16 +0000
Message-ID: <607949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607949
X-GitHub-Login: freekvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.11)

### Steps to reproduce

1. put the proton-vpn in pkgs or pkgs-unstable (both the same error)
2. sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild boot --flake /etc/nixos#io

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/358920141

### Relevant log output

```console
error: Cannot build '/nix/store/nzv8y92is706zr294v8m0jgr3k5gixas-proton-vpn-4.22.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0
         /nix/store/z65wqn662a08smv74z7fm8j2y7dbpz1p-proton-vpn-4.22.0-dist
       Last 25 log lines:
       > Running phase: dropIconThemeCache
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/z65wqn662a08smv74z7fm8j2y7dbpz1p-proton-vpn-4.22.0-dist
       > checking for references to /build/ in /nix/store/z65wqn662a08smv74z7fm8j2y7dbpz1p-proton-vpn-4.22.0-dist...
       > patching script interpreter paths in /nix/store/z65wqn662a08smv74z7fm8j2y7dbpz1p-proton-vpn-4.22.0-dist
       > shrinking RPATHs of ELF executables and libraries in /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0
       > checking for references to /build/ in /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0...
       > patching script interpreter paths in /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0
       > stripping (with command strip and flags -S -p) in /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0/lib /nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0/bin
       > Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
       > wrapping `/nix/store/lrrgk1h0nszzazdr27fivqqg20wdkgf6-proton-vpn-4.22.0/bin/protonvpn-app'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pythonMetadataCheckPhase
       > Executing pythonMetadataCheckPhase
       > No package metadata was found for proton-vpn
       > This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
       > Use the normalized name for the derivation's pname and its attribute name in python3Packages.
       > See https://packaging.python.org/en/latest/specifications/name-normalization/.
       For full logs, run:
         nix log /nix/store/nzv8y92is706zr294v8m0jgr3k5gixas-proton-vpn-4.22.0.drv
error: Cannot build '/nix/store/nbsimsh9mn57h8qbsw8w0hs3xxzf9ivb-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8bc6m8gd20xqs56hajvkjf3f9mh5wdyz-home-manager-path
error: Cannot build '/nix/store/rn2mfk5jnxy2axsl3fzqxc6df7nh6v33-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/1vxqkmb15naidz0w37plx5dwpzb1m2g0-home-manager-generation
error: Cannot build '/nix/store/lylakxv4lgdhl1zcg18vv81czl48d43m-unit-home-manager-freek.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/icgvj3m5lq7qkkqi3ds9m2dkw8z01pn0-unit-home-manager-freek.service
error: Cannot build '/nix/store/8adiicrpdpdznbjwcmq5sps0xcbrzf3b-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/y5g30fmwx2afb20w57qr4av2lxyvcv7g-system-units
error: Cannot build '/nix/store/zbk20fcflarg8jg8q99idvacj4q9334k-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/g5ib2aynjy9ywbd0sr4wp24pm7rbsgds-etc
error: Cannot build '/nix/store/v58agg4fwkqgqpiwvsliwnn26k1hf8ry-nixos-system-io-26.11.20261223.a70507a.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zk79zz26cm69i3zbq67xjwmvvv6fqy2m-nixos-system-io-26.11.20261223.a70507a
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."io".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

I have tried both 26.11 (Stable) and unstable.

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.70, NixOS, 26.11 (Zokor), 26.11.20261223.a70507a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager-25.11.tar.gz, nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/6v4r224yjczqbklqvimrdxasdyal5y56-source`

### Notify maintainers

@anthonyroussel @delafthi @Steinhagen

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607949
