From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipenv fails to create python 2 environment
Date: Tue, 07 Apr 2020 07:37:44 +0000
Message-ID: <84568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84568
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Pipenv seems to have issues to create a python 2 environment.

**To Reproduce**
Steps to reproduce the behavior:
1. run the following nix shell
```nix
with import <nixpkgs> {};
let
  my-python-packages = python-packages: with python-packages; [
    pip
  ];
  my-python = python2.withPackages my-python-packages;
in
  pkgs.mkShell {
    buildInputs = [
      bashInteractive
      my-python
      pipenv
    ];
    shellHook = ''
      pipenv --python ${my-python}/bin/python2 install
    '';
  }
```
2. the following error occurs
```
Creating a virtualenv for this project…
Pipfile: /home/test/dev/cme_t/Pipfile
Using /nix/store/b18p86pzdjgcnlnlqk8666vr1lq7cyx2-python-2.7.17-env/bin/python2 (2.7.17) to create virtualenv…
⠙ Creating virtual environment...Already using interpreter /nix/store/b18p86pzdjgcnlnlqk8666vr1lq7cyx2-python-2.7.17-env/bin/python2.7
New python executable in /home/test/.local/share/virtualenvs/cme_t-MfOry0KB/bin/python2.7
Also creating executable in /home/test/.local/share/virtualenvs/cme_t-MfOry0KB/bin/python
ERROR: The executable /home/test/.local/share/virtualenvs/cme_t-MfOry0KB/bin/python2.7 is not functioning
ERROR: It thinks sys.prefix is u'/nix/store/iqsda3sam7ggpdny92nf42c4axgim0jm-python-2.7.17' (should be u'/home/test/.local/share/virtualenvs/cme_t-MfOry0KB')
ERROR: virtualenv is not compatible with this system or executable
Running virtualenv with interpreter /nix/store/b18p86pzdjgcnlnlqk8666vr1lq7cyx2-python-2.7.17-env/bin/python2

✘ Failed creating virtual environment 
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/5m65w9vqzwrfv5dxsp739awrfm2g8480-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/decorators.py", line 17, in new_func
[pipenv.exceptions.VirtualenvCreationException]:       return f(get_current_context(), *args, **kwargs)
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/5m65w9vqzwrfv5dxsp739awrfm2g8480-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py", line 208, in cli 
[pipenv.exceptions.VirtualenvCreationException]:       clear=state.clear,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/5m65w9vqzwrfv5dxsp739awrfm2g8480-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 574, in ensure_project
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/5m65w9vqzwrfv5dxsp739awrfm2g8480-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 506, in ensure_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       python=python, site_packages=site_packages, pypi_mirror=pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/5m65w9vqzwrfv5dxsp739awrfm2g8480-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 935, in do_create_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       extra=[crayons.blue("{0}".format(c.err)),]
[pipenv.exceptions.VirtualenvCreationException]: 
Failed to create virtual environment.
```
**Expected behavior**
A new python 2 virtual environment is created.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.7, NixOS, 20.09pre215947.82b54d49066 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(test): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pipenv
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84568
