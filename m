From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops 1.4 is broken
Date: Thu, 01 Dec 2016 14:46:04 +0000
Message-ID: <20823.c264191085@nixpkgs.nixlore.dev>
In-Reply-To: <20823@nixpkgs.nixlore.dev>
References: <20823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20823#issuecomment-264191085
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems pysqlite is broken:
```
 nix-shell -I nixpkgs=`pwd` -p sqlite -p pythonPackages.pysqlite --command "python -c 'import sqlite3'"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
  File "/nix/store/rawxj3af8l2sbxv6kpclwx5f1gdxi631-python-2.7.12/lib/python2.7/sqlite3/__init__.py", line 24, in <module>
    from dbapi2 import *
  File "/nix/store/rawxj3af8l2sbxv6kpclwx5f1gdxi631-python-2.7.12/lib/python2.7/sqlite3/dbapi2.py", line 28, in <module>
    from _sqlite3 import *
ImportError: No module named _sqlite3
```
But pythonPackage.sqlite3 is ok. If you replace the pysqlite dep by sqlite3 in nixops expression, nixops works again.
Sorry, I don't really know why pysqlite is borken...
