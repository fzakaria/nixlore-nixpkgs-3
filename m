From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Thu, 27 Sep 2018 00:35:34 +0000
Message-ID: <46852.c424916045@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-424916045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=c24b92c6-4ec4-4c10-867f-e7994d2c12f2)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
SKIP [1] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_savepoint_lost_still_runs' : savepoints not supported
SKIP [3] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'IdentityInsertTest' unsupported on any DB implementation 'sqlite(3.25.2)+pysqlite'
SKIP [15] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'ExtractTest' unsupported on any DB implementation 'sqlite(3.25.2)+pysqlite'
SKIP [3] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'TimestampTest' unsupported on any DB implementation 'sqlite(3.25.2)+pysqlite'
SKIP [1] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_update_deleted_on_rollback' : savepoints not supported
SKIP [1] /nix/store/q76nkdv4hzc255iwiz6bclp734kwnkpy-python2.7-SQLAlchemy-1.2.11/lib/python2.7/site-packages/sqlalchemy/testing/config.py:101: 'test_lastrow_accessor_four' : no sequence support
FAIL test/base/test_tutorials.py::DocTest::()::test_core
===== 1 failed, 7883 passed, 912 skipped, 1 deselected in 1682.92 seconds ======
builder for '/nix/store/z0104b321g43qvi1jxmfhiyaamdsnaxl-python2.7-SQLAlchemy-1.2.11.drv' failed with exit code 1
error: build of '/nix/store/y06zpjfa4yghnyfjg9x73ihkb2rv6zka-python3.6-SQLAlchemy-1.2.11.drv', '/nix/store/z0104b321g43qvi1jxmfhiyaamdsnaxl-python2.7-SQLAlchemy-1.2.11.drv' failed
```
