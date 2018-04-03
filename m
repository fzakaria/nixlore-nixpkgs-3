From: "svend" <svend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 10.1.2 -> 11.9.0
Date: Tue, 03 Apr 2018 22:05:41 +0000
Message-ID: <38166.c378414585@nixpkgs.nixlore.dev>
In-Reply-To: <38166@nixpkgs.nixlore.dev>
References: <38166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38166#issuecomment-378414585
X-GitHub-Login: svend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get the same error as #37547 when testing 11.9.0:
``` console
$ pipenv install
Creating a virtualenv for this project…
Using /nix/store/nm2bq5kkaiq0frm9s0alhy3dg16hqj77-python3-3.6.4/bin/python3.6m (3.6.4) to create virtualenv…
⠋/nix/store/nm2bq5kkaiq0frm9s0alhy3dg16hqj77-python3-3.6.4/bin/python3.6m: Error while finding module specification for 'pipenv.pew' (ModuleNotFoundError: No module named 'pipenv')

Virtualenv location: 
Creating a Pipfile for this project…
Traceback (most recent call last):
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/bin/.pipenv-wrapped", line 12, in <module>
    sys.exit(cli())
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 722, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 697, in main
    rv = self.invoke(ctx)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 1066, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 895, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 535, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/cli.py", line 366, in install
    selective_upgrade=selective_upgrade,
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/core.py", line 1761, in do_install
    skip_requirements=skip_requirements,
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/core.py", line 636, in ensure_project
    ensure_pipfile(validate=validate, skip_requirements=skip_requirements)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/core.py", line 289, in ensure_pipfile
    project.create_pipfile(python=python)
  File "/nix/store/94q0wyignyqvbd9qvh5cx9fr2kzzp4qw-pipenv-11.9.0/lib/python3.6/site-packages/pipenv/project.py", line 518, in create_pipfile
    'python_version': python_version(required_python)[: len('2.7')]
TypeError: 'NoneType' object is not subscriptable
```
