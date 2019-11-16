From: "marchgithub" <marchgithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipenv can't install anything
Date: Sat, 16 Nov 2019 09:37:16 +0000
Message-ID: <73489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73489
X-GitHub-Login: marchgithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
pipenv will fail to install because pip can't find its required modules.

**To Reproduce**
Steps to reproduce the behavior:
1. Install pipenv in your system packages.
2. Run pipenv install on a project with a Pipfile that has any dependencies.

**Expected behavior**
The pip script installed by pipenv should import its required modules correctly.

**Screenshots**
```[pipenv.exceptions.InstallError]: ['Traceback (most recent call last):', '  File "/home/$USER/.local/share/virtualenvs/[environment]/bin/pip", line 6, in <module>', '    from pip._internal.main import main', "ModuleNotFoundError: No module named 'pip._internal.main'"]```
**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.891.80b42e630b2 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels($USER): `"home-manager-19.09.1172.2d896998dc9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73489
