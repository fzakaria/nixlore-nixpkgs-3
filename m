From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next that includes gcc8
Date: Sun, 08 Sep 2019 14:18:09 +0000
Message-ID: <68244.c529206820@nixpkgs.nixlore.dev>
In-Reply-To: <68244@nixpkgs.nixlore.dev>
References: <68244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68244#issuecomment-529206820
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ghc on darwin shows a problem around sphinx, I suppose?
```
make -C utils/haddock/doc html SPHINX_BUILD=/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/bin/sphinx-build
/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/bin/sphinx-build -b html . .build-html
Traceback (most recent call last):
  File "/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/bin/.sphinx-build-wrapped", line 7, in <module>
    from sphinx.cmd.build import main
  File "/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/lib/python3.7/site-packages/sphinx/cmd/build.py", line 25, in <module>
    from sphinx.application import Sphinx
  File "/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/lib/python3.7/site-packages/sphinx/application.py", line 38, in <module>
    from sphinx.registry import SphinxComponentRegistry
  File "/nix/store/xd97694caj013pbf54mi3gnhk3jw5qga-python3.7-sphinx-1.8.3/lib/python3.7/site-packages/sphinx/registry.py", line 19, in <module>
    from pkg_resources import iter_entry_points
ModuleNotFoundError: No module named 'pkg_resources'
```
