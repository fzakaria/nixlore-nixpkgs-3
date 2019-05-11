From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scons: Fix a wrapping issue which overrides your PATH
Date: Sat, 11 May 2019 20:56:57 +0000
Message-ID: <61213.c491543290@nixpkgs.nixlore.dev>
In-Reply-To: <61213@nixpkgs.nixlore.dev>
References: <61213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61213#issuecomment-491543290
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp This is an interesting problem, thanks for the PR :)

To document things a bit on this PR I'll add an example of the current wrapper:
```bash
#! /nix/store/5p8qcz6i13ymgf80kimhx2g9pb5r5nia-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/29xfvq39h5z7af90id0zaa4a09vgpsm7-python-2.7.16/bin:/nix/store/cc85cq9lvy89kcb0806gv3yhq0iawb45-scons-3.0.5/bin:/nix/store/2jh8bf3k21hkc7agik6idy5mjr2yljrx-python2.7-setuptools-41.0.1/bin'${PATH:+':'}$PATH
export PYTHONNOUSERSITE='true'
exec -a "$0" "/nix/store/cc85cq9lvy89kcb0806gv3yhq0iawb45-scons-3.0.5/bin/.scons-wrapped"  "${extraFlagsArray[@]}" "$@"
```

Which ensures that the following binaries are available in `$PATH`:
```bash
/nix/store/29xfvq39h5z7af90id0zaa4a09vgpsm7-python-2.7.16/bin:
2to3  idle  pdb  pdb2.7  pydoc	python	python2  python2.7  python2.7-config  python2-config  python-config  smtpd.py  smtpd.pyc  smtpd.pyo

/nix/store/2jh8bf3k21hkc7agik6idy5mjr2yljrx-python2.7-setuptools-41.0.1/bin:
easy_install  easy_install-2.7

/nix/store/cc85cq9lvy89kcb0806gv3yhq0iawb45-scons-3.0.5/bin:
scons  scons-3.0.5  scons-3.0.5.bat  scons.bat	scons-configure-cache  scons-configure-cache-3.0.5  sconsign  sconsign-3.0.5  scons-time  scons-time-3.0.5
```

**TODO**: Before we merge this PR we have to verify if any of these binaries are required in `$PATH`. If that's the case we could theoretically also suffix `$PATH` or e.g. only include the SCons path.

Theoretically adding additional modules should work via `$PYTHONPATH` (`nix-shell` should set that environment variable for you) as long as they're for Python 2.7.
@knedlsepp did you already try if that works (e.g. by running the build within `nix-shell -I nixpkgs=. -p pythonPackages.XYZ`)?
That solution would however force one to use Python 2.7 (speaking of that, we should also switch SCons to Python 3 at some point, but at least 3.7 isn't officially supported yet).

cc @FRidh (and @risicle who introduced dontWrapPythonPrograms): Do you have any insights/opinions on this? I'm unfortunately not that familiar with our Python infrastructure :o
