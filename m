From: "potjesoep" <potjesoep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nitrokey-app2
Date: Thu, 31 Dec 2026 17:32:44 +0000
Message-ID: <607440.c8261046950@nixpkgs.nixlore.dev>
In-Reply-To: <607440@nixpkgs.nixlore.dev>
References: <607440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607440#issuecomment-8261046950
X-GitHub-Login: potjesoep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will be fixed by [#604466](https://github.com/NixOS/nixpkgs/pull/604466)

when building with that patch applied it gives the same error, so it doesn't seem like that pull fixes the issue

```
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
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/lcfjvdblpsbpj5xv6s5njn7vv89s789j-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/pyproject.toml"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
[1m* Getting build dependencies for wheel...[0m
[1m* Building wheel...[0m
[1m[92mSuccessfully built [4mnitrokeyapp-2.8.0-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nitrokeyapp-2.8.0...OK
Repacking wheel as ./nitrokeyapp-2.8.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nitrokeyapp-2.8.0-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed nitrokeyapp-2.8.0-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: qtOwnPathsHook
@nix { "action": "setPhase", "phase": "qtOwnPathsHook" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
wrapping Qt applications in /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist/bin /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist/sbin /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist/libexec /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist
checking for references to /build/ in /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist...
patching script interpreter paths in /nix/store/pfqdzknyjd9l3a8rvxvvw76qfaxkmm5h-nitrokey-app2-2.8.0-dist
wrapping Qt applications in /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/bin /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/sbin /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/libexec /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0
checking for references to /build/ in /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0...
patching script interpreter paths in /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0
stripping (with command strip and flags -S -p) in /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/lib /nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/9sb465l27m2qv0yj0vrgakr6njid43ww-nitrokey-app2-2.8.0/bin/nitrokey-app2'...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: nitrokeyapp
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
No package metadata was found for nitrokey-app2
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```
