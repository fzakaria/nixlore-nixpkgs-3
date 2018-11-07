From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 09:21:16 +0000
Message-ID: <46852.c436558296@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436558296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=f382f199-3522-48d1-a280-7e9a95136087)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
SKIP [1] /nix/store/pibf6c5awc7k56n74k9fh5xz8a8yjf53-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_sql_expr_w_mods_bump' : sqlite doesn't support 'returning'
SKIP [1] /nix/store/pibf6c5awc7k56n74k9fh5xz8a8yjf53-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update' : no FOR UPDATE NOWAIT support
SKIP [1] /nix/store/pibf6c5awc7k56n74k9fh5xz8a8yjf53-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update_legacy' : no FOR UPDATE NOWAIT support
SKIP [2] /nix/store/pibf6c5awc7k56n74k9fh5xz8a8yjf53-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'ZooMarkTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'
FAIL test/base/test_tutorials.py::DocTest::()::test_core
====== 1 failed, 7911 passed, 912 skipped, 1 deselected in 351.06 seconds ======
/nix/store/7db8k4hr0n621kvnmz6zmzx405919bxs-python3.7-setuptools-40.4.3/lib/python3.7/site-packages/site.py:26: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
  import imp  # Avoid import loop in Python 3
builder for '/nix/store/ybf0lnrn549d2f6ncr6fnjzcvnhvxcw2-python3.7-SQLAlchemy-1.2.13.drv' failed with exit code 1
error: build of '/nix/store/3w6181x97jq8cs8g8mvjl869as02jzx8-python2.7-SQLAlchemy-1.2.13.drv', '/nix/store/ybf0lnrn549d2f6ncr6fnjzcvnhvxcw2-python3.7-SQLAlchemy-1.2.13.drv' failed
```
