From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 21:57:29 +0000
Message-ID: <600960.c7715237135@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#issuecomment-7715237135
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214215729.Yq5G0TpdjHbvQF1fJS73V-cY49mpIyttSSrlNFeIUAw@z>

I can reproduce the failure. Without a fix the test failed twice for me on x86_64-linux, on the current head `b3892cb9`, with the same error as for debtquity on `ac72fc0e`. The test file is unchanged on master (`d8d9f0825e5e`). So the problem comes from the bump and not from the test itself.

**What happens**

The assertion in line 5 of the test script fails (`assert backend_status == "401"` on `machineSqlite`). Pocket ID still answers there with:

```
HTTP/1.1 503 Service Unavailable
Retry-After: 5

Pocket ID is starting
```

In the journal everything is within the same second (21:45:48): first `Pocket ID is starting version=3.1.0`, then `Server listening addr=0.0.0.0:10001` and after that `Connected to database provider=sqlite`. So the server is already listening before the database is ready.

**Cause upstream (v3.1.0)**

- `backend/internal/bootstrap/bootstrap.go`: According to the comment before `startServer`, HTTP requests are deliberately answered right away, so that a liveness probe already passes during the DB migration.
- `backend/internal/bootstrap/router_bootstrap.go`: Until the startup is finished, `startingHandler` returns a 503 for everything except `/livez`.
- `/healthz` is only active after startup and then returns 204.

Under 2.19.x the port was only open once the backend was ready as well. Now it is no longer enough to wait for the port.

**Fix**

Wait for `/healthz` before the assertions. With that the test passed twice, once normally and once with `--rebuild`. On sqlite `/healthz` took 1.72 s, on postgres under 0.2 s.

```diff
       machineSqlite.wait_for_open_port(${toString settingsSqlite.PORT})
+      machineSqlite.wait_until_succeeds("curl -sf http://localhost:${toString settingsSqlite.PORT}/healthz")
...
       machinePostgres.wait_for_open_port(${toString settingsPostgres.PORT})
+      machinePostgres.wait_until_succeeds("curl -sf http://localhost:${toString settingsPostgres.PORT}/healthz")
```

Translated from German.
Assisted-by: Claude Code (Claude Opus 5.5)
