From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jupyterlab_server fails to install (missing json5)
Date: Thu, 07 Nov 2019 04:20:45 +0000
Message-ID: <72965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72965
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
jupyterlab_server (a dependency of jupyterlab) fails to install due to missing json5:

```
...
installing
Executing pipInstallPhase
/opt/revr/tmp/nix-build-python3.7-jupyterlab_server-1.0.6.drv-0/jupyterlab_server-1.0.6/dist /opt/revr/tmp/nix-build-python3.7-jupyterlab_server-1.0.6.drv-0/jupyterlab_server-1
.0.6
Processing ./jupyterlab_server-1.0.6-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement json5 (from jupyterlab-server==1.0.6) (from versions: none)
ERROR: No matching distribution found for json5 (from jupyterlab-server==1.0.6)
builder for '/nix/store/izjzs7nna7kasqfvkjjia68x72yl6x7p-python3.7-jupyterlab_server-1.0.6.drv' failed with exit code 1
error: build of '/nix/store/izjzs7nna7kasqfvkjjia68x72yl6x7p-python3.7-jupyterlab_server-1.0.6.drv' failed
```
**To Reproduce**
```
nix-env -iA nixpkgs.python37Packages.jupyterlab_server
```

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
copying path '/nix/store/rj7dxlrqv236l1avwlgsw2ax59fiwi4f-nix-info' from 'https://cache.nixos.org'...
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-862.34.2.el7.x86_64, Red Hat Enterprise Linux Server, 7.5 (Maipo)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(alex): `"nixpkgs-20.03pre199995.895874d2145"`
 - nixpkgs: `/u/alex/.nix-defexpr/channels_alex/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: jupyterlab_server jupyterlab
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72965
