From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pythonPackages."check-manifest": How to wrap it properly?
Date: Tue, 12 Dec 2017 10:28:51 +0000
Message-ID: <32589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32589
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A Python question.

Package ``check-manifest`` relies on making shell call ``python setup.py sdist`` where python is the interpreter used to run check-manifest itself. With the current Nixpkgs Python setup, the dependencies of check-manifest are only set within the main process and do not propagate when it does shell call to Python.
``` bash
$ nix-build "<nixpkgs>" -A pythonPackages."check-manifest"
/nix/store/dqcbigpnxc2arwvqsg0932c4zbmid2bz-python2.7-check-manifest
$ result/bin/check-manifest
['/nix/store/779afy6nqwpwav76r92djbk652f0d3g0-python-2.7.14/bin/python2.7', 'setup.py', 'sdist', '-d', '/tmp/check-manifest-UD8HKT-sdist'] failed (status 1):
Traceback (most recent call last):
  File "setup.py", line 2, in <module>
    from setuptools import find_packages
ImportError: No module named setuptools
```
Obviously this does work in nix-shell where PYTHONPATH is patched to include all the dependencies (and it propagates in Python to shell calls by default):
```
$ nix-shell -p pythonPackages."check-manifest" --run "check-manifest"
lists of files in version control and sdist match
```
Is there better way than overriding the package to set PYTHONPATH?
``` nix
.overridePythonAttrs(old: {
  postInstall = ''
    for prog in $out/bin/*; do
      wrapProgram $prog \
        --prefix PYTHONPATH : "$PYTHONPATH" \
        --prefix PATH : "$out/bin:$PATH"
    done
  '';
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32589
