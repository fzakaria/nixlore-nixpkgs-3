From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.nkdfu
Date: Tue, 29 Dec 2026 01:16:54 +0000
Message-ID: <608762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608762
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install pynitrokey

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358953761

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
unpacking source archive /nix/store/aqkmk5j9w2iydv3j7935ih7lv5jkw0xd-nkdfu-0.2.tar.gz
source root is nkdfu-0.2
setting SOURCE_DATE_EPOCH to timestamp 1666795604 of file "nkdfu-0.2/nkdfu/__init__.py"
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
Traceback (most recent call last):
  File [35m"/nix/store/rnyvz7bz5gcjx0q5b8c2l2r8fsigwhl3-python3.14-pyproject-hooks-1.3.3/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m406[0m, in [35m<module>[0m
    [31mmain[0m[1;31m()[0m
    [31m~~~~[0m[1;31m^^[0m
  File [35m"/nix/store/rnyvz7bz5gcjx0q5b8c2l2r8fsigwhl3-python3.14-pyproject-hooks-1.3.3/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m381[0m, in [35mmain[0m
    json_out["return_val"] = [31mhook[0m[1;31m(**hook_input["kwargs"])[0m
                             [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/rnyvz7bz5gcjx0q5b8c2l2r8fsigwhl3-python3.14-pyproject-hooks-1.3.3/lib/python3.14/site-packages/pyproject_hooks/_in_process/_in_process.py"[0m, line [35m149[0m, in [35mget_requires_for_build_wheel[0m
    return hook(config_settings)
  File [35m"/nix/store/zi81vaz9njxp110qy0vn0fp4rl17y9qh-python3.14-flit-core-4.2.0/lib/python3.14/site-packages/flit_core/buildapi.py"[0m, line [35m22[0m, in [35mget_requires_for_build_wheel[0m
    info = read_flit_config(pyproj_toml)
  File [35m"/nix/store/zi81vaz9njxp110qy0vn0fp4rl17y9qh-python3.14-flit-core-4.2.0/lib/python3.14/site-packages/flit_core/config.py"[0m, line [35m75[0m, in [35mread_flit_config[0m
    return prep_toml_config(d, path)
  File [35m"/nix/store/zi81vaz9njxp110qy0vn0fp4rl17y9qh-python3.14-flit-core-4.2.0/lib/python3.14/site-packages/flit_core/config.py"[0m, line [35m91[0m, in [35mprep_toml_config[0m
    raise ConfigError(
    ...<3 lines>...
    )
[1;35mflit_core.config.ConfigError[0m: [35mThe [tool.flit.metadata] table is no longer supported. Switch to the standard [project] table or require flit_core<4 to build this package.[0m

[93mTIP[0m pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
[91mERROR[0m Backend subprocess exited when trying to invoke get_requires_for_build_wheel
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

maintainerless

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
GitHub: https://github.com/NixOS/nixpkgs/issues/608762
