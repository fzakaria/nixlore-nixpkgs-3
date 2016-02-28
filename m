From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] services.bepasty: buildEnv for creating PYTHONPATH
Date: Sun, 28 Feb 2016 00:43:58 +0000
Message-ID: <13524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13524
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some time in the past 6 months the behavior of gunicorn changed - only adding the explicit dependencies to the PYTHONPATH is not enough anymore. 

Changes only in `nixos/modules/` not `pkgs/`
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): linux
- [ ] Tested compilation of all pkgs that depend on this change. (not applicable)
- [x] Tested execution of binary products and deployment of service
     tested by deploying simple config:

```
services.bepasty = {
  enable = true;
  servers.internal.secretKey = true;
}
```
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Fixes _"You need gevent installed to use this worker"_ when trying to start up gunicorn with gevent. This is due to an implicit missing dependency (greenlet). This commit prepares a python environment with the two explicit dependencies and then runs gunicorn with this PYTHONPATH.

Without this fix bepasty will not successfully be served by gunicorn

cc @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13524
base-commit: de124cfa79476ec993239e5fb3fce567efcb61b8
