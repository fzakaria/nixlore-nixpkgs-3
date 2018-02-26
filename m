From: "mmerickel" <mmerickel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix run doesn't set PYTHONPATH
Date: Mon, 26 Feb 2018 04:45:31 +0000
Message-ID: <35627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35627
X-GitHub-Login: mmerickel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nix-shell` properly sets `PYTHONPATH` but `nix run` does not. I'm sure this is a misunderstanding but it seems to be a regression in the new `nix run`.

### Steps to reproduce
```
~❯ nix-shell -p python3 python3.pkgs.numpy

[nix-shell:~]$ which python
/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python

[nix-shell:~]$ python
Python 3.6.4 (default, Feb 19 2018, 17:16:57)
[GCC 4.2.1 Compatible Clang 5.0.1 (tags/RELEASE_501/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import numpy
>>>

[nix-shell:~]$ exit
~❯ nix run -f '<nixpkgs>' python3 python3.pkgs.numpy
bash-3.2$ which python
/nix/store/lvyjha5gq7a0dllynjj9i21fk88kvs88-python3-3.6.4/bin/python
bash-3.2$ python
Python 3.6.4 (default, Feb 19 2018, 17:16:57)
[GCC 4.2.1 Compatible Clang 5.0.1 (tags/RELEASE_501/final)] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import numpy
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ModuleNotFoundError: No module named 'numpy'
>>>
```
## Technical details
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.4.0, macOS 10.13.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(michael): `""`
 - channels(root): `"nixpkgs-18.03pre129189.c2fbd472a4e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35627
