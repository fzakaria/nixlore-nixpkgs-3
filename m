From: "psychon" <psychon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 19.03: Awesome Window Manager exposes lgi incorrectly in its LUA_PATH (regression)
Date: Fri, 26 Apr 2019 05:40:41 +0000
Message-ID: <60232.c486932745@nixpkgs.nixlore.dev>
In-Reply-To: <60232@nixpkgs.nixlore.dev>
References: <60232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60232#issuecomment-486932745
X-GitHub-Login: psychon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cc @psychon and @blueyed who might have some insights in regard

Well... I wrote  5465d6f so that one looks fine to me, of course. ;-)
No idea what changed so that 17d3eb2 is necessary or why things would fail without it. Especially the `?.lua` that it adds to `LUA_PATH` during the build seems fishy to me. Does this perhaps simply want to append `;;` to the env var instead? This is interpreted by Lua as "add the default search path here" (which does indeed contain `?.lua`, but also contains more).
Also no idea why 17d3eb2 has to add `LUA_PATH` and `LUA_CPATH` to the wrapper to make things work. `--search` is supposed to handle this and from the top of my head, the only difference should be in `awesome --version` (this tries to `require("lgi.version")`, but does not honor `--search`, so this `require` could fail; everything else is "normal startup" and that definitely honors `--search`).

> the best way would be to use lua environments I had some code somewhere I could push for you to test.

Uhm. So what exactly does `lua.withPackages` do?
https://github.com/NixOS/nixpkgs/blob/e52396ce2c046014314749dc77f695f5c9d8eb47/pkgs/development/interpreters/lua-5/with-packages.nix
Does it simply add something to the env during build? If so, I do not understand what difference that could make here.
