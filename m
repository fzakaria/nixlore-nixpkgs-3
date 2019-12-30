From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Clear Last-Modified if ETag is from store
Date: Mon, 30 Dec 2019 16:55:45 +0000
Message-ID: <76697.c569733050@nixpkgs.nixlore.dev>
In-Reply-To: <76697@nixpkgs.nixlore.dev>
References: <76697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76697#issuecomment-569733050
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner:

>     2. Firefox requests `/test.js` and receives `Last-Modified: 1` and `ETag: aaaaaaaaaa`

Yes, but this is exactly what this is fixing, because this was the behaviour *prior* to the fix and causes Firefox to load it from cache *even* if `ETag` is `bbbbbbbbbb`. So the fix simply strips the `Last-Modified` header.

> The PR then fixes this issue by removing the `Last-Modified` header, right?

Correct.

> However AFAICT this still doesn't fix caching completely: e.g. if `testdir` and `testdir2` were both created by the same derivation. That is, we change the root from `/nix/store/cccccccccc-combined/testdir` to `/nix/store/cccccccccc-combined/testdir2`. Then nginx would always respond with `ETag: cccccccccc` no matter whether we're in `testdir` or `testdir2` and firefox would still use the cached version.

This is correct, however in practice something like this should rarely (if at all) happen and in almost all cases this would result in a different store path. The only thing that I could think of right now, is if you got the wrong directory, run into a HTTP 404 and fix the root directory... however in this case no caching would be involved.

So I think this is only a problem if you request something like `/index.html` from `testdir` first, realise you got the wrong path, change it to `testdir2` (which also has an `index.html`) and *then* you'd end up getting cached content from the browser.

Do you know a practical example where something like this would happen more frequently?
