From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Wed, 28 Mar 2018 23:05:10 +0000
Message-ID: <33270.c377066721@nixpkgs.nixlore.dev>
In-Reply-To: <33270@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#issuecomment-377066721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the PR and updated the packages. https://github.com/NixOS/nixpkgs/pull/37381 fixed the typelib error, the Python one remains:
```
Traceback (most recent call last):
  File "/nix/store/ca6w12vshz0bvbdw7z3k7yr92kqjaq2a-python3-3.6.4/lib/python3.6/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
  File "<frozen importlib._bootstrap>", line 994, in _gcd_import
  File "<frozen importlib._bootstrap>", line 971, in _find_and_load
  File "<frozen importlib._bootstrap>", line 955, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 665, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 678, in exec_module
  File "<frozen importlib._bootstrap>", line 219, in _call_with_frames_removed
  File "/nix/store/2gp3krh7swd9q60m4zafvy286fnr2b1v-gnome-builder-3.28.0/lib/gnome-builder/plugins/make_plugin.py", line 34, in <module>
    class MakeBuildSystem(Ide.Object, Ide.BuildSystem, Gio.AsyncInitable):
  File "/nix/store/x7mkyvwc4d4xmkpza6assbw0yb4nzx34-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/module.py", line 220, in __getattr__
    wrapper = metaclass(name, bases, dict_)
  File "/nix/store/x7mkyvwc4d4xmkpza6assbw0yb4nzx34-python3.6-pygobject-3.26.1/lib/python3.6/site-packages/gi/types.py", line 234, in __init__
    register_interface_info(cls.__info__.get_g_type())
TypeError: must be an interface
00:57:50.0639                                   libpeas[ 17078]:  WARNING: Error loading plugin 'make_plugin'
```
