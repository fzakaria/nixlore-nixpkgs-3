From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Merge Staging
Date: Tue, 30 Aug 2016 11:18:31 +0000
Message-ID: <18083.c243408430@nixpkgs.nixlore.dev>
In-Reply-To: <18083@nixpkgs.nixlore.dev>
References: <18083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18083#issuecomment-243408430
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A perlPackages.DBIxClass` has failing tests:

```
Test Summary Report
-------------------
t/prefetch/grouped.t                              (Wstat: 65280 Tests: 31 Failed: 1)
  Failed test:  28
  Non-zero exit status: 255
  Parse errors: No plan found in TAP output
Files=319, Tests=41280, 130 wallclock secs ( 4.94 usr  0.52 sys + 112.74 cusr 15.30 csys = 133.50 CPU)
Result: FAIL
Failed 1/319 test programs. 1/41280 subtests failed.
make: *** [Makefile:1718: test_dynamic] Error 255
```

Blocks the building of `hydra`.
