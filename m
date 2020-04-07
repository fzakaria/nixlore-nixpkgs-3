From: "wd15" <wd15@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.starlette: 0.12.9 -> 0.13.2
Date: Tue, 07 Apr 2020 17:05:34 +0000
Message-ID: <84566.c610508180@nixpkgs.nixlore.dev>
In-Reply-To: <84566@nixpkgs.nixlore.dev>
References: <84566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84566#issuecomment-610508180
X-GitHub-Login: wd15
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks Fastapi,

Result of `nixpkgs-review pr 84566` [1](https://github.com/Mic92/nixpkgs-review)

  2 package failed to build:
- python37Packages.fastapi
  - python38Packages.fastapi

  2 package built:
- python37Packages.starlette
  - python38Packages.starlette

Starlette was reverted back to 0.12.9 in #84275 for this reason.

However, the latest version of Fastapi works with 0.13.2 of Starlette, so I'll make a PR for that soon.
