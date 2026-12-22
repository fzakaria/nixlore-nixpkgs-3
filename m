From: "LarsArtmann" <LarsArtmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.pip-audit: crashes at import (pip-api's `python -m pip` subprocess finds no pip)
Date: Tue, 22 Dec 2026 15:16:38 +0000
Message-ID: <606003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606003
X-GitHub-Login: LarsArtmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [!NOTE]
> This filing was drafted by GLM-5.3 via Crush from an AI-run investigation, not at my request. When the failure traces to an external report, that source is linked in the body.
>
> - [ ] MANUALLY REVIEWED by `@Lars Artmann` at `[<date-time>]`

**TL;DR:** `python3.14Packages.pip-audit` dies at import on NixOS because `pip-api` shells out to `sys.executable -m pip`, which is the bare interpreter that can't see pip — only the wrapper script's own `addsitedir` list can. The packaged binary is unusable as-is; wrapping it with a `PYTHONPATH` that includes the pip site-packages (env propagates to the subprocess) should fix it.

## Problem

`pip-audit --version` fails immediately on this host (pip-audit 2.10.1, python 3.14.10, pip-api 0.0.35, pip 26.2.2 — all from the nix store):
```
$ pip-audit --version
/nix/store/…-python3-3.14.10/bin/python3.14: No module named pip
Traceback (most recent call last):
  File "…/pip-audit-2.10.1/bin/.pip-audit-wrapped", line 6, in <module>
    from pip_audit._cli import audit
  …
  File "…/pip_audit/_cache.py", line 16, in <module>
    import pip_api
  File "…/pip-api-0.0.35/…/pip_api/__init__.py", line 9, in <module>
    PIP_VERSION: Version = packaging_version.parse(version())
  File "…/pip_api/_call.py", line 16, in call
    result = subprocess.check_output(
        [python_location, "-m", "pip"] + list(args), cwd=cwd, env=env
    )
subprocess.CalledProcessError: Command '['/nix/store/…-python3-3.14.10/bin/python3.14',
'-m', 'pip', '--version']' returned non-zero exit status 1.
```
The chain: the wrapper script (`site.addsitedir`) puts pip's site-packages on the interpreter's path, so the in-process imports work — but `pip-api` calls `_call.py:7` `python_location = os.environ.get("PIPAPI_PYTHON_LOCATION", sys.executable)` and `_call.py:16` `subprocess.check_output([python_location, "-m", "pip"] + args, …)`. The spawned interpreter is the bare `/nix/store/…/bin/python3.14`, which has no pip on its default path and none of the wrapper's `addsitedir` treatment → `No module named pip`.

Reproduced outside any build tool with the store binary directly (`/nix/store/v38f4n3z33bq1pnnc239xr1adnj9canw-pip-audit-2.10.1/bin/pip-audit --version` in `/tmp`), so it's not an environment leak from the caller.

## Impact

The packaged `pip-audit` cannot run at all under nix, so the binary never reaches its first scan. Workaround found: `pip install pip-audit` inside a project venv (a venv interpreter finds its own pip), which is what we run now.

## Fix / Proposal

1. Wrap the `pip-audit` binary with `PYTHONPATH` including the pip site-packages (`${lib.getLib python3Packages.pip}/…/site-packages`); env vars propagate to `pip-api`'s subprocess, so `python -m pip` resolves.
2. Alternatively, `--set-default PIPAPI_PYTHON_LOCATION` to a python that sees pip — pip-api reads that env var first (`_call.py:7`).

💘 Generated with Crush

---
GitHub: https://github.com/NixOS/nixpkgs/issues/606003
