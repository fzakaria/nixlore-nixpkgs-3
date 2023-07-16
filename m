From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 16 Jul 2023 15:04:47 +0000
Message-ID: <43795.c1637115222@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1637115222
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it worth adding “If the package you care about builds statically using nixpkgs’s `pkgStatic`, just use that”

I think that's probably the case.

There might be minor differences, e.g. `static-haskell-nix` might have some more overrides for system libraries to make some additional features work, but most Haskell applications probably don't care about those. Other differences might be `integer-simple` vs `integer-gmp`, I haven't checked which one `pkgsStatic` currently useses, and for `static-haskell-nix` it's a top-level option.
