From: "tavianator" <tavianator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.3.3 -> 1.4
Date: Thu, 02 May 2019 01:51:56 +0000
Message-ID: <60474.c488532215@nixpkgs.nixlore.dev>
In-Reply-To: <60474@nixpkgs.nixlore.dev>
References: <60474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60474#issuecomment-488532215
X-GitHub-Login: tavianator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is the Darwin failure is due to `make release` using LTO.  This looks like the same issue: "https://github.com/NixOS/nixpkgs/issues/19098"

I'm not sure how to fix the toolchain, but it could be worked around by just running plain `make`, which will pick up `CFLAGS` from the environment.
