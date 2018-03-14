From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Wed, 14 Mar 2018 04:14:55 +0000
Message-ID: <31263.c372899315@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-372899315
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a security hole for setuid binaries, patch adds `NIX_LD_LIBRARY_PATH` to the list of unsafe variables.

Ah, I missed that, sorry.

> In practice, `NIX_LD_LIBRARY_PATH` is a fallback path, it is appended, not prepended.

It is appended to something that gets processed before `RPATH`, which is my concern.

But, on the second thought, my idea is not that great for `libGL`+nix-build binaries (but it would probably work for Steam binaries) use case for exactly that reason.

My main concern about `NIX_LD_LIBRARY_PATH` is that I fear that since it overrides _something_, people will start to use it to override things that incorrectly override `LD_LIBRARY_PATH`, and we end up needing another env var for that again.

But we do need a way to override `RPATH`. Hmm.

One possible way to have both is to implement both variables and disallow `NIX_LD_LIBRARY_PATH` for non-nix-build binaries, of course (so that we could always fix things later). But maybe that's a bit too much.

I'll think some more about it, but ATM the more I think about it, the more I like your solution as it, indeed, seems to be the minimal change that can solve both issues.
