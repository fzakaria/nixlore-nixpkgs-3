From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Thu, 16 May 2019 17:35:45 +0000
Message-ID: <61580.c493162374@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-493162374
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure about that *in the case of first-party things shipped with PostgreSQL*. I do not think there's any reasonable way for someone to interface with/link against those meaningfully. They can only be used by `CREATE EXTENSION` in the server process.

For certain third party extensions, I know they *do* ship libraries and headers that can be consumed by other extensions. But that case is handled fine: because those expressions will act normally, have `.lib` and `.dev` outputs, and be part of your `buildInputs` if you need them.

I don't think there are *any* realistic use cases where someone would want all the server libs, but not the binaries in `.bin`. And if you did -- you'd probably want the `include` files anyway, but there's another catch here which is that they are inside `.bin` too, not in a `.dev` output. So having a `.server-libs` output is a net loss: you still need `.bin` anyway for the header files.

---

So, if we cleaned up things as I mentioned earlier -- by putting server extensions in `.bin` -- and someone *did* want them and *did* want to use them in some theoretical scenario, we can just say "use the `.bin` output in your `buildInputs` and it will work". No need for a separate `.server-libs`.

But I think that's a particular, rare-or-impossible enough bridge that we can cross that one when (if) we get to it.
