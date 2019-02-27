From: "dgarzon" <dgarzon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [regression] pipenv fails to create virtualenv in nix-shell.
Date: Wed, 27 Feb 2019 20:20:26 +0000
Message-ID: <56481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56481
X-GitHub-Login: dgarzon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There seem to be a regression of https://github.com/NixOS/nixpkgs/issues/39558 in the current trunk:
```
❯ pipenv run pip --version
Creating a virtualenv for this project…
Using /nix/store/ym0r4mdxf3imislzqvxx4i7snqcfxm57-python3-3.7.2/bin/python3 (3.7.2) to create virtualenv…
⠋ Creating virtual environment...
✘ Failed creating virtual environment
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/damzn67f74zxh2ra3hr99b5hwx569mhi-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py", line 408, in run
[pipenv.exceptions.VirtualenvCreationException]:       command=command, args=args, three=state.three, python=state.python, pypi_mirror=state.pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/damzn67f74zxh2ra3hr99b5hwx569mhi-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 2310, in do_run
[pipenv.exceptions.VirtualenvCreationException]:       three=three, python=python, validate=False, pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/damzn67f74zxh2ra3hr99b5hwx569mhi-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 574, in ensure_project
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/damzn67f74zxh2ra3hr99b5hwx569mhi-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 506, in ensure_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       python=python, site_packages=site_packages, pypi_mirror=pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/damzn67f74zxh2ra3hr99b5hwx569mhi-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 935, in do_create_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       extra=[crayons.blue("{0}".format(c.err)),]
[pipenv.exceptions.VirtualenvCreationException]: /nix/store/ym0r4mdxf3imislzqvxx4i7snqcfxm57-python3-3.7.2/bin/python3.7: No module named virtualenv

Failed to create virtual environment.
```

### Steps to reproduce

```
nix-shell -p pipenv --run 'pipenv run pip --version'
```

## Technical details

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(danielgarzon): `"nixos-19.03pre169108.36f31600749, nixpkgs-19.03pre169106.1a88aa9e0cd"`
 - nixpkgs: `/nix/store/m2381g87jr42fnw7ckhp8x4359mc0nac-dx1v5jfn32pqj8b7k4csmrjspqb7ilj3-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56481
