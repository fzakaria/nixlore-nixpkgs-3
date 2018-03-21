From: "suvash" <suvash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pipenv: 10.1.2 -> 11.8.3
Date: Wed, 21 Mar 2018 11:52:48 +0000
Message-ID: <37547.c374912103@nixpkgs.nixlore.dev>
In-Reply-To: <37547@nixpkgs.nixlore.dev>
References: <37547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37547#issuecomment-374912103
X-GitHub-Login: suvash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berdario @zimbatm @FRidh Can you help figure out why `pipenv --three` etc. doesn't work with this update ? I believe it has something to do with `pew`, but I'm not completely sure.

I installed it manually via `nix-env -f $NIXPKGS_DIR -iA pipenv`, and that went fine.

Error logs below, on usage.
```
> pipenv --three
Creating a virtualenv for this project…
Using /nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3 (3.6.4) to create virtualenv…
⠋/nix/store/b8gd0cbvkm59x8flbc53bvsvmskyig5a-python3-3.6.4/bin/python3.6m: Error while finding module specification for 'pipenv.pew' (ModuleNotFoundError: No module named 'pipenv')

Virtualenv location: 
Creating a Pipfile for this project…
Traceback (most recent call last):
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/bin/.pipenv-wrapped", line 12, in <module>
    sys.exit(cli())
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 722, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 697, in main
    rv = self.invoke(ctx)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 1043, in invoke
    return Command.invoke(self, ctx)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 895, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/core.py", line 535, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/vendor/click/decorators.py", line 17, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/cli.py", line 235, in cli
    three=three, python=python, warn=True, site_packages=site_packages
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/core.py", line 635, in ensure_project
    ensure_pipfile(validate=validate, skip_requirements=skip_requirements)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/core.py", line 289, in ensure_pipfile
    project.create_pipfile(python=python)
  File "/nix/store/b3r698650vk88xrgsqj2rzm0k4a8swvz-pipenv-11.8.3/lib/python3.6/site-packages/pipenv/project.py", line 481, in create_pipfile
    'python_version': python_version(required_python)[: len('2.7')]
TypeError: 'NoneType' object is not subscriptable

```
