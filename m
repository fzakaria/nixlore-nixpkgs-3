From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Wed, 20 Nov 2019 21:55:34 +0000
Message-ID: <73254.c556450409@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-556450409
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[pipenv.exceptions.InstallError]: ['Traceback (most recent call last):', '  File "/Users/zupo/.local/share/virtualenvs/test-6C_DLGjE/bin/pip", line 6, in <module>', '    from pip._internal.main import main', "ModuleNotFoundError: No module named 'pip._internal.main'"]
```
unfortuantely this just means that it's picking up pip from the environment:
```
[nix-shell:~/projects/nixpkgs]$ pipenv install wheel
Installing wheel…
Adding wheel to Pipfile's [packages]…
✔ Installation Succeeded
Installing dependencies from Pipfile.lock (fcf4b1)…
An error occurred while installing wheel==0.33.6 --hash=sha256:10c9da68765315ed98850f8e048347c3eb06dd81822dc2ab1d4fde9dc9702646 --hash=sha256:f4da1763d3becf2e2cd92a14a7c920f0f00eca30fdde9ea992c836685b9faf28! Will try again.
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 1/1 — 00:00:00
Installing initially failed dependencies…
[pipenv.exceptions.InstallError]:   File "/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 1992, in do_install
[pipenv.exceptions.InstallError]:       skip_lock=skip_lock,
[pipenv.exceptions.InstallError]:   File "/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 1253, in do_init
[pipenv.exceptions.InstallError]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.InstallError]:   File "/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 859, in do_install_dependencies
[pipenv.exceptions.InstallError]:       retry_list, procs, failed_deps_queue, requirements_dir, **install_kwargs
[pipenv.exceptions.InstallError]:   File "/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 763, in batch_install
[pipenv.exceptions.InstallError]:       _cleanup_procs(procs, not blocking, failed_deps_queue, retry=retry)
[pipenv.exceptions.InstallError]:   File "/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 681, in _cleanup_procs
[pipenv.exceptions.InstallError]:       raise exceptions.InstallError(c.dep.name, extra=err_lines)
[pipenv.exceptions.InstallError]: []
[pipenv.exceptions.InstallError]: ['Traceback (most recent call last):', '  File "/home/jon/.local/share/virtualenvs/nixpkgs-9itlgSZt/bin/pip", line 6, in <module>', '    from pip._internal.main import main', "ModuleNotFoundError: No module named 'pip._internal.main'"]
ERROR: ERROR: Package installation failed...
  ☤  ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 0/1 — 00:00:00

[nix-shell:~/projects/nixpkgs]$ echo PYTHONPATH
PYTHONPATH

[nix-shell:~/projects/nixpkgs]$ echo $PYTHONPATH
/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages:/nix/store/jvyqrqykg1ln1nwpb5qa9ds12xwbas71-python3.7-certifi-2019.6.16/lib/python3.7/site-packages:/nix/store/4c3z5r6yxsf2cxwwyazhdn92xixn4j5b-python3-3.7.5/lib/python3.7/site-packages:/nix/store/pbsbgky77l7s6sbq32ac2bsh0mqhbw7s-python3.7-setuptools-41.2.0/lib/python3.7/site-packages:/nix/store/mi4khdvzgabzg170an0rjc61cw02sr2f-python3.7-pip-19.2.3/lib/python3.7/site-packages:/nix/store/4rvrlhpfllhfiwczgd0ic0mgfsw86jhf-python3.7-virtualenv-16.4.3/lib/python3.7/site-packages:/nix/store/jyfcmsj081wc1hj6cgwvgpd27h4v6aqn-python3.7-virtualenv-clone-0.5.3/lib/python3.7/site-packages:/nix/store/75h4r36mgdwflk2rx7mq165iyvy8kvq6-pipenv-2018.11.26/lib/python3.7/site-packages:/nix/store/jvyqrqykg1ln1nwpb5qa9ds12xwbas71-python3.7-certifi-2019.6.16/lib/python3.7/site-packages:/nix/store/4c3z5r6yxsf2cxwwyazhdn92xixn4j5b-python3-3.7.5/lib/python3.7/site-packages:/nix/store/pbsbgky77l7s6sbq32ac2bsh0mqhbw7s-python3.7-setuptools-41.2.0/lib/python3.7/site-packages:/nix/store/mi4khdvzgabzg170an0rjc61cw02sr2f-python3.7-pip-19.2.3/lib/python3.7/site-packages:/nix/store/4rvrlhpfllhfiwczgd0ic0mgfsw86jhf-python3.7-virtualenv-16.4.3/lib/python3.7/site-packages:/nix/store/jyfcmsj081wc1hj6cgwvgpd27h4v6aqn-python3.7-virtualenv-clone-0.5.3/lib/python3.7/site-packages

[nix-shell:~/projects/nixpkgs]$ unset PYTHONPATH

[nix-shell:~/projects/nixpkgs]$ pipenv install wheel
Installing wheel…
Adding wheel to Pipfile's [packages]…
✔ Installation Succeeded
Installing dependencies from Pipfile.lock (fcf4b1)…
  🐍   ▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉▉ 1/1 — 00:00:00
To activate this project's virtualenv, run pipenv shell.
Alternatively, run a command inside the virtualenv with pipenv run.
```
Although, this should have been fixed through backports, re-opening as this is still an issue on release-19.09
