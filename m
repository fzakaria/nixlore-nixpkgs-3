From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 1.0.0 -> 1.1.0
Date: Wed, 14 Mar 2018 07:52:38 +0000
Message-ID: <36964.c372933451@nixpkgs.nixlore.dev>
In-Reply-To: <36964@nixpkgs.nixlore.dev>
References: <36964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36964#issuecomment-372933451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36964&attempt_id=4327d6cf-4de7-49e3-b0bd-c422521e97c4)

Attempted: buildbot

Partial log (click to expand)
```
Traceback (most recent call last):
Failure: sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: configured_workers [SQL: u'SELECT DISTINCT configured_workers.buildermasterid \nFROM configured_workers LEFT OUTER JOIN builder_masters ON builder_masters.id = configured_workers.buildermasterid \nWHERE builder_masters.masterid = ?'] [parameters: (10,)] (Background on this error at: http://sqlalche.me/e/e3q8)

buildbot.test.unit.test_db_workers.TestRealDB.test_workerConfiguredManyBuilders
-------------------------------------------------------------------------------
Ran 5259 tests in 389.872s

FAILED (skips=237, errors=11, successes=5018)
builder for '/nix/store/9bjc78ws00ipghvlmmjb5abnfdvr4jnb-buildbot-1.1.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/9bjc78ws00ipghvlmmjb5abnfdvr4jnb-buildbot-1.1.0.drv' failed
```
