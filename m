From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaged versions of Python modules hypothesis and typing are incompatible
Date: Sat, 05 Oct 2019 01:15:20 +0000
Message-ID: <70431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70431
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The Python package "Hypothesis" *optionally* uses the `typing` module.  If `typing` is unavailable it falls back to some dumber behavior but if it is found, it tries to use it.  However, it is incompatible with the version in nixpkgs.  This completely breaks Hypothesis if Hypothesis happens to be used when `typing` is installed (which may be hard to avoid if it is a dependency of another Python package).

**To Reproduce**
```
$ git -C /home/exarkun/Work/nixpkgs rev-parse HEAD
6b899cf083a23191b19520374b6418a50b1c432a

$ nix-shell -I nixpkgs=/home/exarkun/Work/nixpkgs -p 'python.withPackages (ps: [ ps.hypothesis ps.typing ps.enum34 ])' --run 'python -c "import hypothesis"'
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/7m2k8y7dww4km9ibwknzg1k6l5qyr8ig-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/__init__.py", line 26, in <module>
    from hypothesis._settings import settings, Verbosity, Phase, HealthCheck, unlimited
  File "/nix/store/7m2k8y7dww4km9ibwknzg1k6l5qyr8ig-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/_settings.py", line 40, in <module>
    from hypothesis.internal.compat import string_types
  File "/nix/store/7m2k8y7dww4km9ibwknzg1k6l5qyr8ig-python-2.7.16-env/lib/python2.7/site-packages/hypothesis/internal/compat.py", line 302, in <module>
    typing_root_type = (typing._Final, typing._GenericAlias)  # type: ignore
AttributeError: 'module' object has no attribute '_GenericAlias'
```
**Expected behavior**

The `hypothesis` module should import without error and provide its useful testing functionality.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python27Packages.hypothesis
  - python27Packages.typing
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70431
