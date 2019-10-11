From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.block-io: propagate setuptools
Date: Fri, 11 Oct 2019 01:54:19 +0000
Message-ID: <70942.r300434120@nixpkgs.nixlore.dev>
In-Reply-To: <70942@nixpkgs.nixlore.dev>
References: <70942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70942#pullrequestreview-300434120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

before:
```
$ nix-shell --pure -p python3Packages.block-io

[nix-shell:/home/jon/projects/nixpkgs]$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import block_io
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/96qbpvxy8fpa9z9ps5cr34fpvbaipa4r-python3.7-block-io-1.1.10/lib/python3.7/site-packages/block_io/__init__.py", line 7, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
after:
```
[nix-shell:/home/jon/.cache/nix-review/pr-70942]$ nix-shell --pure -p "with import ./nixpkgs {}; python3Packages.block-io"

[nix-shell:/home/jon/.cache/nix-review/pr-70942]$ python
Python 3.7.4 (default, Jul  8 2019, 18:31:06)
[GCC 8.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import block_io
>>>
```
```
[3 built, 5 copied (0.5 MiB), 0.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70942
2 package were build:
python27Packages.block-io python37Packages.block-io
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
