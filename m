From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.mahotas: 1.4.7 -> 1.4.9
Date: Sat, 30 Nov 2019 02:28:49 +0000
Message-ID: <74579.r324874149@nixpkgs.nixlore.dev>
In-Reply-To: <74579@nixpkgs.nixlore.dev>
References: <74579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74579#pullrequestreview-324874149
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

regression:
```
[nix-shell:/home/jon/.cache/nix-review/pr-74579]$ ./results/python37Packages.mahotas/bin/mahotas-features --help
Could not import submodules (exact error was: cannot import name '_bbox' from 'mahotas' (/nix/store/jci7hf9c79vn3mpa0b31sshq36gvvyvs-python3.8-mahotas-1.4.9/lib/python3.8/site-packages/mahotas/__init__.py)).

There are many reasons for this error the most common one is that you have
either not built the packages or have built (using `python setup.py build`) or
installed them (using `python setup.py install`) and then proceeded to test
mahotas **without changing the current directory**.

Try installing and then changing to another directory before importing mahotas.
Traceback (most recent call last):
  File "/nix/store/giikzyrdk1hhm7lhxgrm7jxdz2nz0dr6-python3.8-numpy-1.17.4/lib/python3.8/site-packages/numpy/core/__init__.py", line 17, in <module>
    from . import multiarray
  File "/nix/store/giikzyrdk1hhm7lhxgrm7jxdz2nz0dr6-python3.8-numpy-1.17.4/lib/python3.8/site-packages/numpy/core/multiarray.py", line 14, in <module>
    from . import overrides
```
works fine on master
