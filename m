From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: error nixops deploy
Date: Fri, 14 Feb 2020 23:39:22 +0000
Message-ID: <79849.c586520602@nixpkgs.nixlore.dev>
In-Reply-To: <79849@nixpkgs.nixlore.dev>
References: <79849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79849#issuecomment-586520602
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this exact error message `bash: symbol lookup error: /nix/store/[…]/lib/libpthread.so.0: undefined symbol: __libc_vfork, version GLIBC_PRIVATE` with an `LD_PRELOAD`ed libjemalloc.

In my case, I just disabled that. Idk how or why this might be related to what you're experiencing, but considering the internet didn't seem to know anything about this error message, I guess they're related somehow, because that was also a few days ago with something from nixos-unstable-small.

Seeing your explanation [here](https://github.com/NixOS/nixpkgs/issues/6364#issuecomment-75121608) from 5 years ago, I think I might have an idea what went wrong in my case. Yeah, no. I still have no idea.
