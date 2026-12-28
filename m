From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sendspin
Date: Mon, 28 Dec 2026 09:44:43 +0000
Message-ID: <608399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608399
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Add `pkgs.sendspin` to `environment.systemPackages`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358325606

### Relevant log output
```console
error: Cannot build '/nix/store/vc33hzxchkf7mr9v6nqyijnicmpm4fvg-python3.14-sendspin-9.1.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/mkj2l5bfvr392k5lpzhp38vzxcp35ksr-python3.14-sendspin-9.1.0
         /nix/store/n9h6mgjwa6jpn2m3fqvqrg1dsfimrh01-python3.14-sendspin-9.1.0-dist
       Last 25 log lines:
       > E   ImportError: cannot import name 'SessionUpdateColor' from 'aiosendspin.models.color' (/nix/store/4fmdgkb15g2mifrpsfqpb9ckiwdfcycz-python3.14-aiosendspin-14.0.0/lib/python3.14/site-packages/aiosendspin/models/color.py)
       > _______________ ERROR collecting tests/tui/test_volume_state.py ________________
       > ImportError while importing test module '/build/source/tests/tui/test_volume_state.py'.
       > Hint: make sure your test modules/packages have valid Python names.
       > Traceback:
       > /nix/store/m25558qh08q0f75xw8nkmffjhnrm55n6-python3-3.14.11/lib/python3.14/importlib/__init__.py:88: in import_module
       >     return _bootstrap._gcd_import(name[level:], package, level)
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > tests/tui/test_volume_state.py:11: in <module>
       >     from sendspin.tui.app import AppArgs, AppState, SendspinApp
       > sendspin/tui/app.py:23: in <module>
       >     from aiosendspin.models.core import (
       > E   ImportError: cannot import name 'GroupUpdateServerPayload' from 'aiosendspin.models.core' (/nix/store/4fmdgkb15g2mifrpsfqpb9ckiwdfcycz-python3.14-aiosendspin-14.0.0/lib/python3.14/site-packages/aiosendspin/models/core.py)
       > =========================== short test summary info ============================
       > ERROR tests/serve/test_coordinator.py
       > ERROR tests/serve/test_integration.py
       > ERROR tests/serve/test_ipc.py
       > ERROR tests/serve/test_server.py
       > ERROR tests/serve/test_worker.py
       > ERROR tests/tui/test_create_client.py
       > ERROR tests/tui/test_metadata_clear.py
       > ERROR tests/tui/test_visualizer.py
       > ERROR tests/tui/test_volume_state.py
       > !!!!!!!!!!!!!!!!!!! Interrupted: 9 errors during collection !!!!!!!!!!!!!!!!!!!!
       > ============================== 9 errors in 2.35s ===============================
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@fabaff @SuperSandro2000 Thanks a lot!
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
GitHub: https://github.com/NixOS/nixpkgs/issues/608399
