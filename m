From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: provide a default pager for "psql"
Date: Wed, 05 Feb 2014 12:07:51 +0000
Message-ID: <1681.c34160052@nixpkgs.nixlore.dev>
In-Reply-To: <1681@nixpkgs.nixlore.dev>
References: <1681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1681#issuecomment-34160052
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: Why not? The cost of this is so small, only a one time rebuild (which can be batched up with other big rebuild changes). I don't understand why this would be a bad idea...

I think that when packages call out to non-existing programs that's a packaging bug.

Note that this only sets the _default_ pager, the fallback that is used when $PAGER is unset. $PAGER can still be used to override the pager.

If you don't like the absolute path, how about we change the default from "more" to "less" (still with $PATH lookup). Then at least `sudo psql postgres` will work on NixOS where "less" is in $PATH by default.
