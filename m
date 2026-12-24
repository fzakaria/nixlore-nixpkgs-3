From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mautrix-meta: 26.11 -> 26.12, use goolm by default
Date: Thu, 24 Dec 2026 22:29:36 +0000
Message-ID: <603332.c8048230527@nixpkgs.nixlore.dev>
In-Reply-To: <603332@nixpkgs.nixlore.dev>
References: <603332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603332#issuecomment-8048230527
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 603332 --tests`
Commit: `caaa10f62692a176e57e86fd688990666b95af78`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  ✅ 3 tests built:

- mautrix-meta.tests.mautrix-meta-postgres
- mautrix-meta.tests.version
- mautrix-meta.tests.mautrix-meta-sqlite

  ✅ 2 packages built:

- mautrix-meta
- nixpkgs-manual

---

nixpkgs-manual.tests.manpage-urls
<pre>  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 59, in main
    count[await status]+=1
          ^^^^^^^^^^^^
  File &quot;/nix/store/9xdm5wz44rmygza02q968k91kn2aw0qa-python3-3.14.11-env/lib/python3.14/asyncio/tasks.py&quot;, line 646, in _wait_for_one
    return f.result() if resolve else f
           ~~~~~~~~^^
  File &quot;/nix/store/c240z2k3bg73g6f0g6a40n1dnn1fad6f-manpage-urls.py&quot;, line 32, in check
    async with session.head(url) as resp:
               ~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/9xdm5wz44rmygza02q968k91kn2aw0qa-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 1756, in __aenter__
    self._resp: _RetType_co = await self._coro
                              ^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9xdm5wz44rmygza02q968k91kn2aw0qa-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 900, in _request
    resp = await handler(req)
           ^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9xdm5wz44rmygza02q968k91kn2aw0qa-python3-3.14.11-env/lib/python3.14/site-packages/aiohttp/client.py&quot;, line 858, in _connect_and_send_request
    raise ConnectionTimeoutError(
        f&quot;Connection timeout to host {req.url}&quot;
    ) from exc
aiohttp.client_exceptions.ConnectionTimeoutError: Connection timeout to host https://www.gnu.org/software/coreutils/manual/html_node/cat-invocation.html</pre>
