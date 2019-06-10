From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 0.19.4 -> 0.20.0
Date: Mon, 10 Jun 2019 14:28:00 +0000
Message-ID: <62845.c500437036@nixpkgs.nixlore.dev>
In-Reply-To: <62845@nixpkgs.nixlore.dev>
References: <62845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62845#issuecomment-500437036
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg: I'm triggering the pre and post hooks now (and don't override patchPhase anymore).

I think tzdata was only added as a dependency to fix the path ``/usr/share/zoneinfo`` in the test case ``./tests/stdlib/ttimes.nim``. So it's only needed during the checkPhase and not as a buildInput.
