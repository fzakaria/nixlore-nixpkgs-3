From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sqlite: 3.24.0 -> 3.25.3
Date: Wed, 07 Nov 2018 08:40:24 +0000
Message-ID: <46852.c436546848@nixpkgs.nixlore.dev>
In-Reply-To: <46852@nixpkgs.nixlore.dev>
References: <46852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46852#issuecomment-436546848
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46852&attempt_id=fffef227-83dd-42b7-ae0e-d8ba31a469a1)

Attempted: pythonPackages.sqlalchemy, python3Packages.sqlalchemy

Partial log (click to expand)
```
SKIP [1] /nix/store/vsz81qznkdr0vv9z8f81ssnkrzjljhcx-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_sql_expr_w_mods_bump' : sqlite doesn't support 'returning'
SKIP [1] /nix/store/vsz81qznkdr0vv9z8f81ssnkrzjljhcx-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update' : no FOR UPDATE NOWAIT support
SKIP [1] /nix/store/vsz81qznkdr0vv9z8f81ssnkrzjljhcx-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'test_versioncheck_for_update_legacy' : no FOR UPDATE NOWAIT support
SKIP [2] /nix/store/vsz81qznkdr0vv9z8f81ssnkrzjljhcx-python3.7-SQLAlchemy-1.2.13/lib/python3.7/site-packages/sqlalchemy/testing/config.py:101: 'ZooMarkTest' unsupported on any DB implementation 'sqlite(3.25.3)+pysqlite'
FAIL test/base/test_tutorials.py::DocTest::()::test_core
====== 1 failed, 7911 passed, 912 skipped, 1 deselected in 380.16 seconds ======
/nix/store/25wda5iz0xqdwl4krqvp4p0m4q35mlbr-python3.7-setuptools-40.4.3/lib/python3.7/site-packages/site.py:26: DeprecationWarning: the imp module is deprecated in favour of importlib; see the module's documentation for alternative uses
  import imp  # Avoid import loop in Python 3
builder for '/nix/store/9mrfhrpkbwd3h1vy68y4p13qrvc6gv28-python3.7-SQLAlchemy-1.2.13.drv' failed with exit code 1
error: build of '/nix/store/9mrfhrpkbwd3h1vy68y4p13qrvc6gv28-python3.7-SQLAlchemy-1.2.13.drv', '/nix/store/aj3qfw6xwwfib97pp7nzl2c39ad5kga0-python2.7-SQLAlchemy-1.2.13.drv' failed
```
