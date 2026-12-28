From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flask-dramatiq: fix build
Date: Mon, 28 Dec 2026 20:59:34 +0000
Message-ID: <608548.c8164129111@nixpkgs.nixlore.dev>
In-Reply-To: <608548@nixpkgs.nixlore.dev>
References: <608548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608548#issuecomment-8164129111
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 608548`
Commit: `561d820ab583c2c72b4ad15c346ff5364f03bfc8`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- fittrackee

  ✅ 2 packages built:

- python314Packages.flask-dramatiq
- canaille

---

fittrackee
<pre>            ^^^^^^^^^^^^^^^^^^^^^^^^
/nix/store/ig9kidpyqa4q87vq6gslkq7hw03z0rpz-python3.14-sqlalchemy-2.1.10/lib/python3.14/site-packages/sqlalchemy/dialects/postgresql/psycopg.py:498: in import_dbapi
    import psycopg
E   ModuleNotFoundError: No module named &#x27;psycopg&#x27;
=========================== short test summary info ============================
ERROR fittrackee/tests/media/test_media_commands.py
ERROR fittrackee/tests/users/test_users_commands.py
ERROR fittrackee/tests/workouts/test_workouts_commands.py
!!!!!!!!!!!!!!!!!!! Interrupted: 3 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 3 errors in 7.66s ===============================
stopping postgresql
waiting for server to shut down....2026-12-28 20:53:00.146 UTC [1885] LOG:  received fast shutdown request
2026-12-28 20:53:00.164 UTC [1885] LOG:  aborting any active transactions
2026-12-28 20:53:00.166 UTC [1885] LOG:  background worker &quot;logical replication launcher&quot; (PID 1894) exited with exit code 1
2026-12-28 20:53:00.166 UTC [1889] LOG:  shutting down
2026-12-28 20:53:00.174 UTC [1889] LOG:  checkpoint starting: shutdown immediate
2026-12-28 20:53:00.385 UTC [1889] LOG:  checkpoint complete: wrote 1990 buffers (12.1%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 1 recycled; write=0.028 s, sync=0.160 s, total=0.220 s; sync files=328, longest=0.006 s, average=0.001 s; distance=14163 kB, estimate=14163 kB; lsn=0/254CFB0, redo lsn=0/254CFB0
2026-12-28 20:53:00.419 UTC [1885] LOG:  database system is shut down
 done
server stopped</pre>
