From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nox
Date: Fri, 25 Dec 2026 13:09:23 +0000
Message-ID: <607209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607209
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install nox

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

idk, maybe this one? https://hydra.nixos.org/build/358782413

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
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/slf8x1z2sd0mcs0y75k8064r7i42f28i-nix-nox-0.0.6.tar.gz
source root is nix-nox-0.0.6
setting SOURCE_DATE_EPOCH to timestamp 1505573785 of file "nix-nox-0.0.6/setup.cfg"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2p5sifvfvkn4jnzxszm641cvypdk7v09-nox-review-wip.patch
patching file nox/review.py
applying patch /nix/store/248f4kxia9in0bmm0wzlia0wznh5lnj9-move-to-attrs.patch
patching file nox/update.py
patching file requirements.txt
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
[93mWARNING[0m Invalid dash-separated key 'author-email' in 'metadata' (setup.cfg), please use the underscore name 'author_email' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'author-email' will not be supported in future
        versions. Please use the underscore name 'author_email' instead.


        Available configuration options are listed in:
        https://setuptools.pypa.io/en/latest/userguide/declarative_config.html

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://github.com/pypa/setuptools/discussions/5011 for details.
        ********************************************************************************

!!
[93mWARNING[0m Invalid dash-separated key 'description-file' in 'metadata' (setup.cfg), please use the underscore name 'description_file' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.


        Available configuration options are listed in:
        https://setuptools.pypa.io/en/latest/userguide/declarative_config.html

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://github.com/pypa/setuptools/discussions/5011 for details.
        ********************************************************************************

!!
[1m* Building wheel...[0m
running bdist_wheel
running build
running build_py
creating build/lib/nox/tests
copying nox/tests/__init__.py -> build/lib/nox/tests
copying nox/tests/test_review.py -> build/lib/nox/tests
copying nox/cache.py -> build/lib/nox
copying nox/nixpkgs_repo.py -> build/lib/nox
copying nox/search.py -> build/lib/nox
copying nox/review.py -> build/lib/nox
copying nox/update.py -> build/lib/nox
running egg_info
writing nix_nox.egg-info/PKG-INFO
writing dependency_links to nix_nox.egg-info/dependency_links.txt
writing entry points to nix_nox.egg-info/entry_points.txt
writing requirements to nix_nox.egg-info/requires.txt
writing top-level names to nix_nox.egg-info/top_level.txt
[pbr] Reusing existing SOURCES.txt
installing to build/bdist.linux-x86_64/wheel
running install
[pbr] Generating AUTHORS
[pbr] AUTHORS complete (0.0s)
running install_lib
creating build/bdist.linux-x86_64/wheel
creating build/bdist.linux-x86_64/wheel/nox
creating build/bdist.linux-x86_64/wheel/nox/tests
copying build/lib/nox/tests/__init__.py -> build/bdist.linux-x86_64/wheel/./nox/tests
copying build/lib/nox/tests/test_review.py -> build/bdist.linux-x86_64/wheel/./nox/tests
copying build/lib/nox/cache.py -> build/bdist.linux-x86_64/wheel/./nox
copying build/lib/nox/nixpkgs_repo.py -> build/bdist.linux-x86_64/wheel/./nox
copying build/lib/nox/search.py -> build/bdist.linux-x86_64/wheel/./nox
copying build/lib/nox/review.py -> build/bdist.linux-x86_64/wheel/./nox
copying build/lib/nox/update.py -> build/bdist.linux-x86_64/wheel/./nox
running install_egg_info
Copying nix_nox.egg-info to build/bdist.linux-x86_64/wheel/./nix_nox-0.0.6-py3.14.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/nix_nox-0.0.6.dist-info/WHEEL
creating '/build/nix-nox-0.0.6/dist/.tmp-lnxg1ebt/nix_nox-0.0.6-py3-none-any.whl' and adding 'build/bdist.linux-x86_64/wheel' to it
adding 'nix_nox-0.0.6.dist-info/licenses/AUTHORS'
adding 'nix_nox-0.0.6.dist-info/licenses/LICENSE'
adding 'nox/cache.py'
adding 'nox/nixpkgs_repo.py'
adding 'nox/review.py'
adding 'nox/search.py'
adding 'nox/update.py'
adding 'nox/tests/__init__.py'
adding 'nox/tests/test_review.py'
adding 'nix_nox-0.0.6.dist-info/METADATA'
adding 'nix_nox-0.0.6.dist-info/WHEEL'
adding 'nix_nox-0.0.6.dist-info/entry_points.txt'
adding 'nix_nox-0.0.6.dist-info/pbr.json'
adding 'nix_nox-0.0.6.dist-info/top_level.txt'
adding 'nix_nox-0.0.6.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
[93mWARNING[0m Unknown distribution option: 'test_suite'
[93mWARNING[0m Invalid dash-separated key 'author-email' in 'metadata' (setup.cfg), please use the underscore name 'author_email' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'author-email' will not be supported in future
        versions. Please use the underscore name 'author_email' instead.
        (Affected: nix-nox).

        Available configuration options are listed in:
        https://setuptools.pypa.io/en/latest/userguide/declarative_config.html

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://github.com/pypa/setuptools/discussions/5011 for details.
        ********************************************************************************

!!
[93mWARNING[0m Invalid dash-separated key 'description-file' in 'metadata' (setup.cfg), please use the underscore name 'description_file' instead.
!!

        ********************************************************************************
        Usage of dash-separated 'description-file' will not be supported in future
        versions. Please use the underscore name 'description_file' instead.
        (Affected: nix-nox).

        Available configuration options are listed in:
        https://setuptools.pypa.io/en/latest/userguide/declarative_config.html

        This deprecation is overdue, please update your project and remove deprecated
        calls to avoid build errors in the future.

        See https://github.com/pypa/setuptools/discussions/5011 for details.
        ********************************************************************************

!!
[1m[92mSuccessfully built [4mnix_nox-0.0.6-py3-none-any.whl[0m[1m[92m[0m
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nix_nox-0.0.6-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
/nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/lib/python3.14/site-packages/nox/review.py:124: SyntaxWarning: "\." is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\."? A raw string is also an option.
  m = re.match('^(?:https?://(?:www\.)?github\.com/([^/]+/[^/]+)/pull/)?([0-9]+)$', pr, re.IGNORECASE)
/nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/lib/python3.14/site-packages/nox/review.py:124: SyntaxWarning: "\." is an invalid escape sequence. Such sequences will not work in the future. Did you mean "\\."? A raw string is also an option.
  m = re.match('^(?:https?://(?:www\.)?github\.com/([^/]+/[^/]+)/pull/)?([0-9]+)$', pr, re.IGNORECASE)
Successfully installed nix_nox-0.0.6-py3-none-any.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { "action": "setPhase", "phase": "pythonOutputDistPhase" }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/f9abxg4r3y75i65xyfp6w522lz5yr6jj-nox-0.0.6-dist
checking for references to /build/ in /nix/store/f9abxg4r3y75i65xyfp6w522lz5yr6jj-nox-0.0.6-dist...
patching script interpreter paths in /nix/store/f9abxg4r3y75i65xyfp6w522lz5yr6jj-nox-0.0.6-dist
shrinking RPATHs of ELF executables and libraries in /nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6
checking for references to /build/ in /nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6...
patching script interpreter paths in /nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6
stripping (with command strip and flags -S -p) in /nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/lib /nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/bin
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/bin/nox'...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/bin/nox-review'...
Rewriting #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/bin/python3.14 to #!/nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11
wrapping `/nix/store/bd4yh54hcvklsa2034ahg49qyhr6dl9v-nox-0.0.6/bin/nox-update'...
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
Check whether the following modules can be imported: nox
Running phase: pythonMetadataCheckPhase
@nix { "action": "setPhase", "phase": "pythonMetadataCheckPhase" }
Executing pythonMetadataCheckPhase
No package metadata was found for nox
This usually means that the derivation's pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation's pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@madjar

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607209
