From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Mon, 09 Sep 2019 19:37:34 +0000
Message-ID: <68321.c529633084@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-529633084
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've updated sanic to the latest release. This required several other cascading changes:

 - The newer version of `sanic` now depends on `requests-async`, which in turn depends on `httpcore`. These aren't in nixpkgs, but they are also marked as deprecated by their author. So rather than introduce an already-dying maintenance burden, I've declared them just as local packages within `sanic`.
 - The `h11` Python package in the dependency graph was already broken for Python 3, so fixed that (by applying a one-line patch from their repo that has yet to be released).
 - The `uvicorn` framework is used for `sanic` testing, and this was pinned to an old version of `uvloop`. I've updated this, and tested with all the other packages that depend on `uvicorn` (edit: this is `fastapi` and `starlette` as well as `sanic`, where I tested a minimal web server for each).

I've tested the result on both nixos and macOS, and everything looks good so far.
