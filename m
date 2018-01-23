From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: add NIX_LD_LIBRARY_PATH
Date: Tue, 23 Jan 2018 11:42:05 +0000
Message-ID: <31263.c359765022@nixpkgs.nixlore.dev>
In-Reply-To: <31263@nixpkgs.nixlore.dev>
References: <31263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-359765022
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See discussion above (https://github.com/NixOS/nixpkgs/pull/31263#issuecomment-343573615 in particular) on why `/usr/lib` would not help. 

You mean this?

> The problem is that we don't have _any_ directory that is not searched for libraries by default (for the sake of purity), so `/usr/lib` won't help too.

That, of course, is exactly the thing I propose to change.

Or do you mean

> On `/etc/ld-nix.so.cache` -- this won't actually help because one still needs `LD_LIBRARY_PATH` for things like `/run/opengl-driver`.

from a comment by @abbradar in #31182.

Firstly, I don't see how "won't actually help" can be the case. `LD_LIBRARY_PATH` will be overridden? So what? Why can't you just put `/run/opengl-driver` into the `ld-nix.so.cache` in the first place?

Secondly, lets imagine for a second that `LD_LIBRARY_PATH` always gets `:/usr/lib:/lib` appended by some wild-patched-glibc magic. Wouldn't that solve all the problems without requiring any `ld-nix.so.cache` things? I wouldn't dare to propose use such wild magic though-out all of NixOS, but its looks fine to me for Steam chroots.
