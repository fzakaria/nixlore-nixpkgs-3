From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqlite update broke pythonPackages.sqlalchemy[7-9]
Date: Fri, 18 Mar 2016 19:10:44 +0000
Message-ID: <14026.c198499575@nixpkgs.nixlore.dev>
In-Reply-To: <14026@nixpkgs.nixlore.dev>
References: <14026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14026#issuecomment-198499575
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be complete, the build problem is a test failure:
```
patching script interpreter paths in /nix/store/v8lq5q24j1isy0i5dclg2kiiwrbmv45z-python2.7-SQLAlchemy-0.7.10
running install tests
/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./lib/sqlalchemy/dialects/access/base.py:163: SAWarning: The access dialect is not yet ported to SQLAlchemy 0.6/0.7
  super(AccessDialect, self).__init__(**params)
....SSS.......S.....................SS.....................................................................................................S......SSS.SSS...............................SS.SS.....
.......SSSS.............S.......SSS.SS...............SSS..........S.......SSSSSS.SSSSS......................SSSSSSSS.SSS.SSSSS....................................................................
...........................................S.............................S..S.....................................................S..................SS...........S..S.S..S..SSS.S.S.S....SS......
.............................S...SS....SSSS..................SS......S.S....SS.SS....S.SS.........................................................................................................
..................................................................................................................................................................................................
..................................................................................................................................................................................................
..................................................................................................................................................................................................
..................................................................................................................................................................................................
...................................................................................................................................................................................................................................................................................................................................................................................................$.................................................................................................................................................................................................$...................................................................................................................................S.............................................................$....................................................................................................................................................................................S............$.................................................................................................................................................................................................$.................................................................................................................................................................................................$.................................................................................................................................................................................................$.................................S.............S..S.................S...................................................................................SSSSSSSS...SSSSSSS...S..SS...SS..........$....S.............................S...........................................................................................................S..................................................$.......................................................................................................S...SS...S.S...S....SS....................................................................$................................................................................................................................................................................................S$.....S...............FE...........................S..........S..................S..SSS...........................................................................................................$....................................................SSSSSS
======================================================================
ERROR: test.sql.test_query.QueryTest.test_column_accessor_sqlite_translated
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/4rdqlx810h9484h7cricwmyinkm9x3r6-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "<string>", line 1, in <lambda>
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./test/lib/exclusions.py", line 45, in decorate
    return fn(*args, **kw)
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./test/sql/test_query.py", line 800, in test_column_accessor_sqlite_translated
    eq_(r['query_users.user_id'], 1)
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./lib/sqlalchemy/engine/base.py", line 2615, in __getitem__
    processor, obj, index = self._parent._key_fallback(key)
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./lib/sqlalchemy/engine/base.py", line 2834, in _key_fallback
    expression._string_or_unprintable(key))
NoSuchColumnError: "Could not locate column in row for column 'query_users.user_id'"

======================================================================
FAIL: test.sql.test_query.QueryTest.test_column_accessor_sqlite_raw
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/4rdqlx810h9484h7cricwmyinkm9x3r6-python2.7-nose-1.3.7/lib/python2.7/site-packages/nose/case.py", line 197, in runTest
    self.test(*self.arg)
  File "<string>", line 1, in <lambda>
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./test/lib/exclusions.py", line 45, in decorate
    return fn(*args, **kw)
  File "/tmp/nix-build-python2.7-SQLAlchemy-0.7.10.drv-0/SQLAlchemy-0.7.10/./test/sql/test_query.py", line 783, in test_column_accessor_sqlite_raw
    assert 'user_id' not in r
AssertionError

----------------------------------------------------------------------
Ran 4069 tests in 224.118s

FAILED (SKIP=145, errors=1, failures=1)
builder for ‘/nix/store/7clj3bcixsjw8pl1rq65bv75n2kn8nwh-python2.7-SQLAlchemy-0.7.10.drv’ failed with exit code 1
error: build of ‘/nix/store/7clj3bcixsjw8pl1rq65bv75n2kn8nwh-python2.7-SQLAlchemy-0.7.10.drv’ failed
```
I also checked, we cannot downgrade sqlite only for few pythonPackages, the entire python (and package set) have to be changed.

Any preferred way to go?
