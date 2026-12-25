From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umap: fix build
Date: Fri, 25 Dec 2026 19:57:26 +0000
Message-ID: <607324.c8075138237@nixpkgs.nixlore.dev>
In-Reply-To: <607324@nixpkgs.nixlore.dev>
References: <607324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607324#issuecomment-8075138237
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 607324`
Commit: `8fe9766395e715c6df2d832b1d94ae190fb34957`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- umap

---
### `aarch64-linux`

  ✅ 1 package built:

- umap

---

umap
<pre>ERROR umap/tests/test_datalayer_views.py::test_version_should_return_403_if_not_allowed - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_views.py::test_websocket_token_is_generated_for_anonymous - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_anonymous_can_access_map_with_share_status_accessible[2] - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_dashboard.py::test_user_dashboard_display_user_team_maps[0] - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_download_my_map_blocked_or_deleted[99] - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_map_views.py::test_non_public_map_should_have_noindex_meta - django.db.utils.OperationalError: out of shared memory
ERROR umap/tests/test_dashboard.py::test_user_dashboard_display_user_team_maps[3] - django.db.utils.OperationalError: out of shared memory
================ 124 passed, 144 warnings, 151 errors in 23.71s ================
Loaded local config from umap/tests/settings.py
stopping postgresql
waiting for server to shut down....2026-12-25 19:56:30.249 UTC [1289] LOG:  received fast shutdown request
2026-12-25 19:56:30.250 UTC [1289] LOG:  aborting any active transactions
2026-12-25 19:56:30.251 UTC [1289] LOG:  background worker &quot;logical replication launcher&quot; (PID 1298) exited with exit code 1
2026-12-25 19:56:30.887 UTC [1293] LOG:  checkpoint complete: wrote 7629 buffers (46.6%), wrote 3 SLRU buffers; 0 WAL file(s) added, 0 removed, 33 recycled; write=17.724 s, sync=0.572 s, total=18.986 s; sync files=22875, longest=0.001 s, average=0.001 s; distance=543324 kB, estimate=543324 kB; lsn=0/257BC808, redo lsn=0/22A0F5A0
2026-12-25 19:56:30.888 UTC [1293] LOG:  shutting down
2026-12-25 19:56:30.889 UTC [1293] LOG:  checkpoint starting: shutdown immediate
2026-12-25 19:56:30.977 UTC [1293] LOG:  checkpoint complete: wrote 550 buffers (3.4%), wrote 2 SLRU buffers; 0 WAL file(s) added, 0 removed, 3 recycled; write=0.007 s, sync=0.080 s, total=0.089 s; sync files=298, longest=0.001 s, average=0.001 s; distance=46772 kB, estimate=493669 kB; lsn=0/257BC880, redo lsn=0/257BC880
2026-12-25 19:56:30.994 UTC [1289] LOG:  database system is shut down
 done
server stopped</pre>
