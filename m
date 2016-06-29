From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: applications are affected by PYTHONPATH
Date: Wed, 29 Jun 2016 10:00:13 +0000
Message-ID: <16591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16591
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pythonpath leaks into subprocesses all over the place
### Steps to reproduce an example
- `nix-env -i nox`
- `nix-shell -p python27Packages.enum34`
- `nox -h`
```
[nix-shell:~]$ nox -h
Traceback (most recent call last):
  File "/nix/store/6n255nladjbailvkkhs0ai0ls01iiphq-python2.7-enum34-1.0.4/lib/python2.7/site-packages/enum/__init__.py", line 371, in __getattr__
    return cls._member_map_[name]
KeyError: '_convert'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/wf1za4si6rl5y45kcxhslyjq9wywcakr-nox-0.0.3/bin/.nox-wrapped", line 8, in <module>
    from nox.search import main
  File "/nix/store/wf1za4si6rl5y45kcxhslyjq9wywcakr-nox-0.0.3/lib/python3.5/site-packages/nox/search.py", line 4, in <module>
    import subprocess
  File "/nix/store/q17rbyq94md0z91g289d5p8rc2q2b60c-python3-3.5.1/lib/python3.5/subprocess.py", line 364, in <module>
    import signal
  File "/nix/store/q17rbyq94md0z91g289d5p8rc2q2b60c-python3-3.5.1/lib/python3.5/signal.py", line 8, in <module>
    _IntEnum._convert(
  File "/nix/store/6n255nladjbailvkkhs0ai0ls01iiphq-python2.7-enum34-1.0.4/lib/python2.7/site-packages/enum/__init__.py", line 373, in __getattr__
    raise AttributeError(name)
AttributeError: _convert
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16591
