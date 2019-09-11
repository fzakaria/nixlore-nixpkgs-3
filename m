From: "simonchatts" <simonchatts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sanic: 19.3.1 -> 19.6.3 (and fix websockets and other issues)
Date: Wed, 11 Sep 2019 08:51:22 +0000
Message-ID: <68321.c530286528@nixpkgs.nixlore.dev>
In-Reply-To: <68321@nixpkgs.nixlore.dev>
References: <68321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68321#issuecomment-530286528
X-GitHub-Login: simonchatts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann I assume this is tradeoff judgment aimed at the reviewers and code owners. But I can say that without some sort of changes like these, in 19.09:

 - `h11` is broken for python3 (and hence dependent packages like `uvicorn`, `fastapi`, `starlette` and `wsproto`)
 - `sanic`’s websockets functionality is broken
