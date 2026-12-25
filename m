From: "KingRocco21" <KingRocco21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nitrokey-app2
Date: Fri, 25 Dec 2026 23:33:44 +0000
Message-ID: <607440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607440
X-GitHub-Login: KingRocco21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225233344.Sjk5mZHOprPZO1uccUcsYnd5tUm9i3dN8JBXvpJg3qA@z>

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Attempt to build nitrokey-app2

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358706031/step/1/log

### Relevant log output

```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-metadata-check-hook.sh
Using pythonMetadataCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/8f5m7ifl9vzlh23w7hli9hvb8ms00yh2-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pyproject.toml"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mnitrokeyapp-2.5.2-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nitrokeyapp-2.5.2...OK
Repacking wheel as ./nitrokeyapp-2.5.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nitrokeyapp-2.5.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: glibPreInstallPhase
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed nitrokeyapp-2.5.2-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: qtOwnPathsHook
Running phase: fixupPhase
wrapping Qt applications in /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist/bin /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist/sbin /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist/libexec /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist
checking for references to /build/ in /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist...
patching script interpreter paths in /nix/store/mdij5i7rq0r2798xcyk9mvxmmhh67ixs-nitrokey-app2-2.5.2-dist
wrapping Qt applications in /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/bin /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/sbin /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/libexec /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2
checking for references to /build/ in /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2...
patching script interpreter paths in /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2
stripping (with command strip and flags -S -p) in /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/lib /nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/bin
Rewriting #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11/bin/python3.14 to #!/nix/store/hx7126sihp5cwj1fk5p4yklh493qsayd-python3-3.14.11
wrapping `/nix/store/1c7nrrmnjk42sq0nibhajdnbyx3bfs12-nitrokey-app2-2.5.2/bin/nitrokeyapp'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitrokeyapp
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for nitrokey-app2
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```

### Additional context

The Python project name has been different from the derivation's pname for [3 years](https://github.com/Nitrokey/nitrokey-app2/blame/main/pyproject.toml#L6), so something else may have caused this issue. [This recent change](https://github.com/Nitrokey/nitrokey-app2/pull/459) might be related.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.4.0-cachyos, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/ylp7amg8n56i7r2f183sl0c558wgyir1-source`


### Notify maintainers

@999eagle 
@panicgh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607440
