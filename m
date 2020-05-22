From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv fails to create python 2 environment
Date: Fri, 22 May 2020 19:19:53 +0000
Message-ID: <84568.c632868701@nixpkgs.nixlore.dev>
In-Reply-To: <84568@nixpkgs.nixlore.dev>
References: <84568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84568#issuecomment-632868701
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it kind of works with the update but needs further investigation.
nix-shell --pure
```
Creating a virtualenv for this project…
Pipfile: /build/pipenv-2018.11.26/Pipfile
Using /nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/bin/python3.7 (3.7.7) to create virtualenv…
⠴ Creating virtual environment...created virtual environment CPython3.7.7.final.0-64 in 1826ms
  creator CPython3Posix(dest=/build/tmp.32ZxozFQqH/.local/share/virtualenvs/pipenv-2018.11.26-Gjbla3QK, clear=False, global=False)
  seeder FromAppData(download=False, pip=latest, setuptools=latest, wheel=latest, via=copy, app_data_dir=/build/tmp.32ZxozFQqH/.local/share/virtualenv/seed-app-data/v1.0.1)
  activators BashActivator,CShellActivator,FishActivator,PowerShellActivator,PythonActivator,XonshActivator

✔ Successfully created virtual environment!
Virtualenv location: /build/tmp.32ZxozFQqH/.local/share/virtualenvs/pipenv-2018.11.26-Gjbla3QK
Creating a Pipfile for this project…
Installing /build/tmp.32ZxozFQqH/wheel-src…
Adding wheel to Pipfile's [packages]…
✔ Installation Succeeded
Pipfile.lock not found, creating…
Locking [dev-packages] dependencies…
Locking [packages] dependencies…
Updated Pipfile.lock (1ffcde)!
Installing dependencies from Pipfile.lock (1ffcde)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 1/1 — 00:00:06— 00:00:00
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
pythonCatchConflictsPhase
pythonRemoveBinBytecodePhase
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
dircolors: no SHELL environment variable, and no shell type option given
Warning: the environment variable LANG is not set!
We recommend setting this in ~/.profile (or equivalent) for proper expected behavior.
Creating a virtualenv for this project…
Pipfile: /home/alab/ws/test-84568/Pipfile
Using /nix/store/yg3iiyaivms4mdmdxz294haz35widw65-python-2.7.18-env/bin/python2 (2.7.18) to create virtualenv…
⠏ Creating virtual environment...ValueError: source and destination is the same /nix/store/38kz3j1a87cq5y59k5w7k9yk4cqgc5b2-python-2.7.18/lib/python2.7/os.py

✘ Failed creating virtual environment
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/91ja7417hw2lxph9nwnbm78133imjgfy-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/decorators.py", line 17, in new_func
[pipenv.exceptions.VirtualenvCreationException]:       return f(get_current_context(), *args, **kwargs)
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/91ja7417hw2lxph9nwnbm78133imjgfy-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py", line 208, in cli
[pipenv.exceptions.VirtualenvCreationException]:       clear=state.clear,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/91ja7417hw2lxph9nwnbm78133imjgfy-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 574, in ensure_project
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/91ja7417hw2lxph9nwnbm78133imjgfy-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 506, in ensure_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       python=python, site_packages=site_packages, pypi_mirror=pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/91ja7417hw2lxph9nwnbm78133imjgfy-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 935, in do_create_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       extra=[crayons.blue("{0}".format(c.err)),]
[pipenv.exceptions.VirtualenvCreationException]:
Failed to create virtual environment.

[nix-shell:~/ws/test-84568]$ python --version
Python 2.7.18

[nix-shell:~/ws/test-84568]$ exit
tutnix ~/ws/test-84568
% python --version
Python 3.7.7
```
-- edit

A patch for `virtualenv`, that makes it work with python2.7, but does not make it use the site-packages from python.withPackages.

virtualenv-python2.patch
```diff
diff --git a/src/virtualenv/discovery/py_info.py b/src/virtualenv/discovery/py_info.py
index 6f12128..98cf661 100644
--- a/src/virtualenv/discovery/py_info.py
+++ b/src/virtualenv/discovery/py_info.py
@@ -51,13 +51,17 @@ class PythonInfo(object):
         self.version = u(sys.version)
         self.os = u(os.name)

+        config_vars = None if sys.version_info.major is not 2 else sysconfig._CONFIG_VARS
+        base_prefix = None if config_vars is None else config_vars["prefix"]
+        base_exec_prefix = None if config_vars is None else config_vars["exec_prefix"]
+
         # information about the prefix - determines python home
         self.prefix = u(abs_path(getattr(sys, "prefix", None)))  # prefix we think
-        self.base_prefix = u(abs_path(getattr(sys, "base_prefix", None)))  # venv
+        self.base_prefix = u(abs_path(getattr(sys, "base_prefix", base_prefix)))  # venv
         self.real_prefix = u(abs_path(getattr(sys, "real_prefix", None)))  # old virtualenv

         # information about the exec prefix - dynamic stdlib modules
-        self.base_exec_prefix = u(abs_path(getattr(sys, "base_exec_prefix", None)))
+        self.base_exec_prefix = u(abs_path(getattr(sys, "base_exec_prefix", base_exec_prefix)))
         self.exec_prefix = u(abs_path(getattr(sys, "exec_prefix", None)))
```
-- edit edit the patch contained a wrong major version
-- edit edit edit

What it does, is, it mimics the behavior of python3 versions, in that it sets the `base_prefix` and `base_exec_prefix` attributes to the `python2.7` binary, which the wrapped `python2.withPackages` python is executing when invoked through `virtualenv` with the `py_info.py` as first argument.

This is observable in a `nix-shell` with
```
virtualenv --python python2.7 -vv --clear .virtualenv
```
