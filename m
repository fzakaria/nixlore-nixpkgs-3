From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Document stdlib
Date: Sun, 28 Feb 2016 22:01:26 +0000
Message-ID: <13546.c189953938@nixpkgs.nixlore.dev>
In-Reply-To: <13546@nixpkgs.nixlore.dev>
References: <13546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13546#issuecomment-189953938
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra better like that ?

I just finished documenting lib/attrsset and found two oddities:
- `matchAttrs { cpu = { bits = 64; }; } (mkSystem { })` throws "error: value is a built-in function while a set was expected" if the left is included in the right.
- deepSeqAttrs always returns `y` regardless of `x`. Is uses `deepSeqList` which has a similar behaviour. Since both are only used together I would be tempted to mark them as deprecated.
