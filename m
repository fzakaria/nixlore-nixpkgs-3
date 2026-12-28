From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] surrealdb: 3.0.0 -> 3.3.5; surrealdb-surrealkv: 3.0.0 -> 4.0.2; surrealdb-rocksdb: init at 11.0.0-4-unstable-2026-04-27
Date: Mon, 28 Dec 2026 15:46:48 +0000
Message-ID: <584181.c8155697908@nixpkgs.nixlore.dev>
In-Reply-To: <584181@nixpkgs.nixlore.dev>
References: <584181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584181#issuecomment-8155697908
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584181 --tests`
Commit: `667b4bf29ebd5db226748d3257d7b8838ab93003`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 3 tests built:

- nixpkgs-manual.tests.manpage-urls
- surrealdb.tests.version
- surrealdb-surrealkv.tests.version

  ✅ 4 packages built:

- nixpkgs-manual
- surrealdb-rocksdb
- surrealdb
- surrealdb-surrealkv

---
### `aarch64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ✅ 3 tests built:

- surrealdb-surrealkv.tests.version
- surrealdb.tests.version
- nixpkgs-manual.tests.manpage-urls

  ✅ 4 packages built:

- surrealdb
- surrealdb-rocksdb
- surrealdb-surrealkv
- nixpkgs-manual

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  ✅ 2 tests built:

- surrealdb-surrealkv.tests.version
- surrealdb.tests.version

  ✅ 4 packages built:

- nixpkgs-manual
- surrealdb-surrealkv
- surrealdb-rocksdb
- surrealdb

---

nixpkgs-manual.tests.manpage-urls
<pre>  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 59, in main
    count[await status]+=1
          ^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/asyncio/tasks.py&quot;, line 646, in _wait_for_one
    return f.result() if resolve else f
           ~~~~~~~~^^
  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 32, in check
    async with session.head(url) as resp:
               ~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 1756, in __aenter__
    self._resp: _RetType_co = await self._coro
                              ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 900, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/pm7s53c77xyxmmn972b3v6ki7vbcq43v-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 858, in _connect_and_send_request
    raise ConnectionTimeoutError(
        f&quot;Connection timeout to host {req.url}&quot;
    ) from exc
aiohttp.client_exceptions.ConnectionTimeoutError: Connection timeout to host https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html</pre>
