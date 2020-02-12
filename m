From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Wed, 12 Feb 2020 10:37:11 +0000
Message-ID: <79870.c585141991@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-585141991
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Warning: unmatched variable LUA_LIBDIR`

This seems to be the root cause of the issue. 

That's a hard issue to debug. What I've done in the meantime is test `luarocks install luv` (with the right environment from a `shell.nix`) and it ran flawlessly. Moreover, I couldn't figure out the difference between `libluv` and `luv` - they both install different `.so` files but I can't point a difference between the two upstream.

I've opened an issue on Luarocks' end: https://github.com/luarocks/luarocks/issues/1155 .

Besides that, I noticed that https://github.com/luvit/luv (whether that's `libluv` or `luv`) is outdated - we have `1.30.0` and they have `1.34.1`. @teto perhaps we should update it so we'd be more confident the issue wasn't fixed upstream and hasn't landed here yet?

I'm ccing @manveru, @rvolosatovs and @Ma27 as the maintainers of Neovim which is the sole user of `lua.pkgs.libluv`.
