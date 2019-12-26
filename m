From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rootbrowse in ROOT package cannot launch properly on macOS
Date: Thu, 26 Dec 2019 05:15:31 +0000
Message-ID: <76524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76524
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I think this is another @veprbl problem:

After installing root (I'm using `nix-darwin`), when I launch `rootbrowse`, I got the following error:
```
Traceback (most recent call last):
  File "/run/current-system/sw/bin/rootbrowse", line 10, in <module>
    import cmdLineUtils
ModuleNotFoundError: No module named 'cmdLineUtils'
```
I managed to find an _improper_ workaround: First I located the installation directory of `root`:
```
/nix/store/<hash>-root-6.18.04
```
Then I manually specify the location of the Python library `cmdLineUtils` that comes with `root`:
```
export PYTHONPATH=/nix/store/<hash>-root-6.18.04/lib
```
Now `rootbrowse` can launch properly.

**To Reproduce**
Steps to reproduce the behavior:
1. List `root` in `environment.systemPackages`
2. `darwin-rebuild switch`
3. Launch `rootbrowse` in terminal

**Expected behavior**
It should run without problem.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(syp): `""`
 - channels(root): `"darwin, nixpkgs-20.03pre206486.a8fc904c7c0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76524
