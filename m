From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox: refactor, add options; tor-browser: package a version directly usable via nix
Date: Sun, 16 Apr 2017 19:01:02 +0000
Message-ID: <24733.c294368162@nixpkgs.nixlore.dev>
In-Reply-To: <24733@nixpkgs.nixlore.dev>
References: <24733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24733#issuecomment-294368162
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> `crashreported` -> `crashreporter`.

Fixed.

> IMHO this PR could do without the sarcastic remarks at Mozilla's expense...

Fixed? IMHO those remarks are pretty remarkable, because they made me
look at what Firefox sends for "telemetry" with mitm-proxy and gasp a
little.

> This applies `callPackage` to something that isn't a package.

So do the most of `recurseIntoAttrs` expressions in `all-packages.nix`.
Do you want me to replace `callPackage` with `import` and `inherit`s or
what? Please, elaborate.

> Please keep common.nix and packages.nix in one file. That keeps life simple.

Nah. Its for future proofing. I have a couple of (really ugly) patches
in the queue that try to build PaleMoon and GNUZilla using the same
expression. In any case, having a separate file for "packages" wouldn't
hurt. Also, almost every other package like that does the same (wine,
xen, programming languages).
