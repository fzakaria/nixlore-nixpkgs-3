From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Sun, 30 Oct 2016 12:48:49 +0000
Message-ID: <15931.c257149141@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-257149141
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under what circumstance a code won't see `__NIX_FILE__` macro? I thought that adding `-D__NIX_FILE__=__FILE__` to `NIX_CFLAGS_COMPILE` in a setup-hook should be enough.

I see no easy way to deal with `xorg` headers either (except potentially dangerous `__FILE__` redefinition). Also, I don't really like the complexity of the solution.

Why can't we instead apply the solution that was used before `#line` introduction? What if we make it a setup-hook instead (extended to `lib`) so that it is applied to all dependent packages? Doing so we avoid any changes in header files, and we will be fixing the exact cause of the problem: the extra `/nix/store/` references in libraries and binaries.
