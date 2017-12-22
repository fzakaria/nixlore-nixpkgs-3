From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratox: 0.2.1 -> 0.4
Date: Fri, 22 Dec 2017 22:28:33 +0000
Message-ID: <32417.c353684448@nixpkgs.nixlore.dev>
In-Reply-To: <32417@nixpkgs.nixlore.dev>
References: <32417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32417#issuecomment-353684448
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `ratox` was able to bootstrap DHT for me.

Maybe some DHT nodes were offline when I tested it. The original patch
is from SLNOS (I prefer things with proper ncurses UI, not with bare
FIFOs), I just saw it pushed to SLNOS and decided to play with it a bit.
If it works for you, you should totally just merge it. I'm too lazy to
play with it again.

> `ratox` should not explicitly link with `libsodium` and `libmsgpack`
> because it does not include their headers and is not linked with them
> statically. I have removed the change to `libtoxcore`.

I see you patched `ratox` for this, which is fine and if it compiles and
runs properly, then LGTM. But I don't see how propagating those things
as in the original patchset could hurt. I could be used to simplify
other expressions using `libtoxcore` that do link those libraries (e.g.
qTox) and then `ratox` doesn't need to be patched (who cares about a
couple of entries in the ELF header).
