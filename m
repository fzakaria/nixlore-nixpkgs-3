From: "fkarg" <fkarg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python37Packages.tox not working
Date: Sun, 05 Apr 2020 13:01:38 +0000
Message-ID: <84353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84353
X-GitHub-Login: fkarg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`tox` is a generic virtualenv management and test command line tool (more information [here](https://tox.readthedocs.io/en/latest/)), and installing the corresponding package (`python37Packages.tox`) does not give you a working version.

**To Reproduce**

    $ nix-shell -p python37Packages.tox --run 'tox --version'
    Traceback (most recent call last):
      File "/nix/store/81ql72znimxxgygy0zvcjp9x6cqy9igd-python3.7-tox-3.7.0/bin/.tox-wrapped", line 7, in <module>
        from tox import cmdline
      File "/nix/store/81ql72znimxxgygy0zvcjp9x6cqy9igd-python3.7-tox-3.7.0/lib/python3.7/site-packages/tox/__init__.py", line 32, in <module>
        from .session import cmdline  # noqa
      File "/nix/store/81ql72znimxxgygy0zvcjp9x6cqy9igd-python3.7-tox-3.7.0/lib/python3.7/site-packages/tox/session.py", line 19, in <module>
        import pkg_resources
    ModuleNotFoundError: No module named 'pkg_resources'

**Expected behavior**
A working `tox` package.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 19.09.2345.6d445f8398d (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2345.6d445f8398d"`
 - channels(fkarg): `"nixos-19.09.2284.bf7c0f0461e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84353
