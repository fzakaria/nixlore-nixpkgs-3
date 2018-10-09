From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Tue, 09 Oct 2018 12:51:04 +0000
Message-ID: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `pipenv install` in a project that doesn't already have a venv fails with the following message:
```
 $ pipenv install                                                                                                                                                                                
Creating a virtualenv for this project...
Pipfile: /path/to/Pipfile
Using /nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3.6m (3.6.6) to create virtualenv...
⠋/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/bin/python3.6m: Error while finding module specification for 'pipenv.pew' (ModuleNotFoundError: No module named 'pipenv')

Virtualenv location: 
Traceback (most recent call last):
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/bin/.pipenv-wrapped", line 12, in <module>
    sys.exit(cli())
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 722, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 697, in main
    rv = self.invoke(ctx)
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 1066, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 895, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 535, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/cli.py", line 435, in install
    selective_upgrade=selective_upgrade,
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/core.py", line 1759, in do_install
    pypi_mirror=pypi_mirror,
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/core.py", line 614, in ensure_project
    path_to_python = which('python') or which('py')
  File "/nix/store/wayj9fv1kmvp6rnzjyjv70kzqh87k2q7-pipenv-2018.7.1/lib/python3.6/site-packages/pipenv/core.py", line 115, in which
    p = os.path.join(location, 'bin', command)
  File "/nix/store/1c4zshbxizcsvyj46fwf5jj10h41wf6i-python3-3.6.6/lib/python3.6/posixpath.py", line 80, in join
    a = os.fspath(a)
TypeError: expected str, bytes or os.PathLike object, not NoneType
```
This happens when Pipenv is installed with `nix-env -i pipenv` or by adding it to `systemPackages`, but not when ran in a `nix-shell -p pipenv`. It also does not happen if the venv already exists.

Running `pipenv --rm && pipenv install` triggers the error again (if ran outside of `nix-shell`).

### Steps to reproduce

1. `nix-env -i pipenv`
2. `cd $(mktemp -d)`
3. `pipenv install`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.12, NixOS, 19.03pre154487.0a7e258012b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre154487.0a7e258012b"`
 - channels(teo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48107
