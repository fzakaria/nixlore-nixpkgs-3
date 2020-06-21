From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 12.2.7->13.2.4
Date: Sun, 21 Jun 2020 00:11:50 +0000
Message-ID: <49866.c647060211@nixpkgs.nixlore.dev>
In-Reply-To: <49866@nixpkgs.nixlore.dev>
References: <49866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49866#issuecomment-647060211
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> "The only thing" that needs to be fixed iirc is the dashboard plugin. The problem there is that they are using an embedded python interprenter, which they instrument through the CPython API. This means that our munging with env vars and so, to get stuff to find the relevant python env for it, doesn't have any effect.
> This in turn results in the env being lost between the loading of a module and executing it

@lejonet Can you explain this a bit further?

I'm trying to get the dashboard to work with Ceph 15.2.3, and get:
```
10 mgr[py] Computed sys.path '/nix/store/ahn8d1bnkrvj7gbxc90cwqq037g740rs-ceph-15.2.3/lib/python3.7/site-packages:/nix/store/4naw242f2izj1rs55hxcc66zifqcqbn0-python3-3.7.6-env/lib/python3.7/site-packages:/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python37.zip:/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7:/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7/lib-dynload:/nix/store/icpiyydgbnp62pvdh96ff0g4by2zy145-ceph-unwrapped-15.2.3/share/ceph/mgr:/nix/store/55b9ip7xkpimaccw9pa0vacy5q94f5xa-python3-3.7.6/lib/python3.7/site-packages'
-1 mgr[py] Module not found: 'cephadm'
-1 mgr[py] Traceback (most recent call last):
  File "/nix/store/icpiyydgbnp62pvdh96ff0g4by2zy145-ceph-unwrapped-15.2.3/share/ceph/mgr/cephadm/__init__.py", line 6, in <module>
    from .module import CephadmOrchestrator
  File "/nix/store/icpiyydgbnp62pvdh96ff0g4by2zy145-ceph-unwrapped-15.2.3/share/ceph/mgr/cephadm/module.py", line 31, in <module>
    from ceph.deployment import inventory, translate
ModuleNotFoundError: No module named 'ceph'

-1 mgr[py] Class not found in module 'cephadm'
```
which is [this](https://github.com/ceph/ceph/blob/9fd2f65f91d9246fae2c841a6222d34d121680ee/src/mgr/PyModule.cc#L673-L679).

I do not understand why it cannot find the `ceph` module, because it uses [`PySys_SetPath(get_site_packages())`](https://github.com/ceph/ceph/blob/9fd2f65f91d9246fae2c841a6222d34d121680ee/src/mgr/PyModule.cc#L342-L345) which correctly includes `/nix/store/...-ceph-15.2.3/lib/python3.7/site-packages/` (which contains `ceph-1.0.0-py3.7.egg/ceph/__init__.py`), and if I set `PYTHONPATH` to this for my `python3` and `import ceph`, that works just fine.

What does the CPython API do different that results in this breakage?
