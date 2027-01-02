From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tftui: 0.13.5 -> 0.14.1
Date: Sat, 02 Jan 2027 16:26:27 +0000
Message-ID: <610671.c8311305249@nixpkgs.nixlore.dev>
In-Reply-To: <610671@nixpkgs.nixlore.dev>
References: <610671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610671#issuecomment-8311305249
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610671 --tests`
Commit: `64b80d4aebaa453c8d8b1c0e5120de9cf9347610`

---
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- nixpkgs-manual.tests.manpage-urls

  ✅ 2 packages built:

- nixpkgs-manual
- tftui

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
