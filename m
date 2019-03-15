From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: include gdb as a propagated input
Date: Fri, 15 Mar 2019 20:34:19 +0000
Message-ID: <57590.c473432109@nixpkgs.nixlore.dev>
In-Reply-To: <57590@nixpkgs.nixlore.dev>
References: <57590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57590#issuecomment-473432109
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That would be more idiomatic Nix

Whether or not one or another is more idiomatic is up to opinion of maintainer (in my opinion, both are so pervasive calling one more "idiomatic" than the other is largely a moot point).

> would be slightly more reliable

This is not really true in my experience, especially compared to `makeWrapper`; in practice programmers regularly refactor code and move things around, making updates for changes like this more tedious as you may have to search the source code to ensure things keep working (in this case, it will fail outright if GDB is not available; in many other circumstances the functionality may be more subtle to ensure it keeps working correctly.) `substituteInPlace` can also often become tricky or annoying to use because you often have to use a unique search prefix to ensure only exact cases you call for are matched, and this happens more often than most people would like (you often cannot just search `X` or `"X`" or even `= "X"` because you will hit too many otherwise irrelevant matches and break the program.)

You can alternatively write a `.patch` for it, but in this case that's a bit overkill, IMO.

But even then, in this case, `rr` is a complicated enough codebase and I cannot easily even *find* where it re-invokes GDB without downloading and looking over the source; I of course could not be trying hard enough. On the other hand, I have enough things to do that putting time into this particular endeavor is, on all counts, mostly a waste. In contrast, `wrapProgram` works all the time and has easy to understand semantics and is much easier to refactor and change over the course of an expressions life.

There are of course uses for the family of substitute functions -- they obviously do not do the same thing, so some instances will have advantages and some won't. And I use them (`substutitute*`, `.patch` files) plenty. But I don't think either of these arguments mean very much in this particular instance, and as an `rr` maintainer, `wrapProgram` seems perfectly fine.
