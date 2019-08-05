From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ipdb: 0.12 -> 0.12.2
Date: Mon, 05 Aug 2019 17:51:48 +0000
Message-ID: <66085.r270914935@nixpkgs.nixlore.dev>
In-Reply-To: <66085@nixpkgs.nixlore.dev>
References: <66085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66085#pullrequestreview-270914935
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python2 version seems to be broken:
```
[nix-shell:~/.cache/nix-review/pr-66085]$ ./results/python27Packages.ipdb/bin/ipdb --help
Traceback (most recent call last):
  File "/nix/store/wmzqhkdbs3862d044n4vyk5lj5yp4s46-python2.7-ipdb-0.12.2/bin/.ipdb-wrapped", line 7, in <module>
    from ipdb.__main__ import main
  File "/nix/store/s2n66xgdv8xf1g8mmxpyy0dplshm523y-python3.7-ipdb-0.12.2/lib/python3.7/site-packages/ipdb/__init__.py", line 7, in <module>
    from ipdb.__main__ import set_trace, post_mortem, pm, run             # noqa
  File "/nix/store/s2n66xgdv8xf1g8mmxpyy0dplshm523y-python3.7-ipdb-0.12.2/lib/python3.7/site-packages/ipdb/__main__.py", line 105
    print(m.__repr__(), file=sys.stderr)
                            ^
SyntaxError: invalid syntax
```
you can see that python3 is bleeding into python2 PYTHONPATH.
