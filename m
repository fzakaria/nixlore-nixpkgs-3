From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson sometimes generates incorrect GIR paths
Date: Mon, 19 Mar 2018 08:08:59 +0000
Message-ID: <34988.c374130427@nixpkgs.nixlore.dev>
In-Reply-To: <34988@nixpkgs.nixlore.dev>
References: <34988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34988#issuecomment-374130427
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We want to distinguish between two cases:
> 1. The link is to the `/nix/store` and we want the absolute path
> 2. The link is not to the nix store and we **only** want  the soname

Yep.

> The original pattern in `_ldd_library_pattern` will produce only sonames, correctly extracting the left hand side of the ldd output

Yes, unless you use OpenBSD or something.

> (the upstream comment for `_ldd_library_pattern` is rather confusing as it seems to use the wrong library name `libpangoft2` which doesn't produce any match at all, so I'm assuming they mean `libpangoft2-1).

They meant `libpangoft2-1.0`. Library name `libpangoft2-1` would also match `libpangoft2-1.0.so`, I guess they assume there will be no such library. A problem might occur with gspell, which has `libgspell-1` as the library name which would also match `libgspell-10.so` but only if you linked against both.

> Would it make sense to patch `_resolve_non_libtool` instead, so we don't have to implement control flow in a regular expression?

Yes this would be the cleanest, it will even allow to fix the upstream the two aforementioned bugs without us having to update the thing. I was too focused on regex composition to consider using two functions.
