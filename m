From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Mon, 13 Apr 2020 18:27:57 +0000
Message-ID: <85103.c613028717@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-613028717
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm much happier with the `@...@` wrapping, but I'm interested in why you reached for that rather than just `$output` (or `${placeholder "output"}` at the declaration site, if plain `$output` would be hard to substitute). While I don't have a strong opinion on this, I would certainly like it more if it was consistent with how we refer to outputs basically everywhere else (maybe this has already been discussed; please point me there if that's the case).

I'm also just curious about the lack of path separators (`:`) in the "NEW" example's `GI_TYPELIB_PATH` -- does bash treat `ASDF=one:two:three` the same as `ASDF=one\ntwo\nthree`?
