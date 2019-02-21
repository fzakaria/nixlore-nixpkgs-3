From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Thu, 21 Feb 2019 05:04:13 +0000
Message-ID: <56078.c465863145@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#issuecomment-465863145
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review! I rebased on `python-unstable` and cherry-picked `scikit-build` from `staging` but it fails to compile with the following error:
```
running install tests
Traceback (most recent call last):
  File "/nix/store/09mdhcj2hvavnb9i54h4hmz3fq84mjm8-python3.7-pluggy-0.8.1/lib/python3.7/site-packages/pluggy/manager.py", line 268, in load_setuptools_entrypoints
    plugin = ep.load()
  File "/nix/store/lkqfyvvhs48p8ya5axn17gr6qlsklvm1-python3.7-bootstrapped-pip-19.0.2/lib/python3.7/site-packages/pkg_resources/__init__.py", line 2410, in load
    self.require(*args, **kwargs)
  File "/nix/store/lkqfyvvhs48p8ya5axn17gr6qlsklvm1-python3.7-bootstrapped-pip-19.0.2/lib/python3.7/site-packages/pkg_resources/__init__.py", line 2433, in require
    items = working_set.resolve(reqs, env, installer, extras=self.extras)
  File "/nix/store/lkqfyvvhs48p8ya5axn17gr6qlsklvm1-python3.7-bootstrapped-pip-19.0.2/lib/python3.7/site-packages/pkg_resources/__init__.py", line 791, in resolve
    raise VersionConflict(dist, req).with_context(dependent_req)
pkg_resources.VersionConflict: (pytest 4.2.1 (/nix/store/w6cl19k25xmdx12hdms0mf91s0x7gaf9-python3.7-pytest-4.2.1/lib/python3.7/site-packages), Requirement.parse('pytest<4.0.0'))
```
I'm trying to figure out what's wrong.
