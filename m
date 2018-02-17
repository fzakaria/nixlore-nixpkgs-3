From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildbot: 0.9.15.post1 -> 1.0.0
Date: Sat, 17 Feb 2018 08:00:42 +0000
Message-ID: <35061.c366424977@nixpkgs.nixlore.dev>
In-Reply-To: <35061@nixpkgs.nixlore.dev>
References: <35061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35061#issuecomment-366424977
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35061&attempt_id=91f4f36b-0284-4f6e-a96f-205c45eaeac6)

Partial log (click to expand)
```
Failure: sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: configured_workers [SQL: u'SELECT DISTINCT configured_workers.buildermasterid \nFROM configured_workers LEFT OUTER JOIN builder_masters ON builder_masters.id = configured_workers.buildermasterid \nWHERE builder_masters.masterid = ?'] [parameters: (10,)] (Background on this error at: http://sqlalche.me/e/e3q8)

buildbot.test.unit.test_db_workers.TestRealDB.test_workerConfiguredManyBuilders
-------------------------------------------------------------------------------
Ran 5255 tests in 390.301s

FAILED (skips=237, errors=11, successes=5014)
builder for '/nix/store/5v7i3fq54y571birga83pq9qv4gr4b1y-buildbot-1.0.0.drv' failed with exit code 1
cannot build derivation '/nix/store/fyc0d01wqpsra5c5mba01x6rphsznfg4-wrapped-buildbot-1.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5v7i3fq54y571birga83pq9qv4gr4b1y-buildbot-1.0.0.drv', '/nix/store/fyc0d01wqpsra5c5mba01x6rphsznfg4-wrapped-buildbot-1.0.0.drv' failed
```
