From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix inconsistent caching of VM xchg dirs
Date: Mon, 25 May 2020 11:40:52 +0000
Message-ID: <82258.c633530455@nixpkgs.nixlore.dev>
In-Reply-To: <82258@nixpkgs.nixlore.dev>
References: <82258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82258#issuecomment-633530455
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli removing the `sync` in the test driver will lead to bugs in case we add a cached backend in the future. I'll let you decide whether to drop it.

I consider the `sync` a workaround implemented to explicitly flush caches, which hides away the broken caching behaviour. If other applications in the test use `/tmp/xchg` directly, we also can't tell them they need to use `sync`.

If we add back some caching, it should properly invalidate caches on external changes (like an nfs share would do), so we should remove these workarounds - please drop the `sync`.
