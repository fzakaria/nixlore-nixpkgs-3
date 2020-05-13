From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Wed, 13 May 2020 05:01:57 +0000
Message-ID: <84072.rc424173483@nixpkgs.nixlore.dev>
In-Reply-To: <84072.rc412637286@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.rc412637286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r424173483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch b/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch
> @@ -0,0 +1,30 @@
> +Call the linker with -O1 -Bsymbolic-functions.
> +
> +Based on debian/patches/link-opt.diff in the Debian package `python3`.

IIRC, sources only carry the latest revision they have for a given Debian release:

https://sources.debian.org/src/python3.2/

Maybe there is some archive site but I do not see revision `-6` in the above link.

Salsa should be stable enough, we can always deal with breakage like we did when they switched from Alioth to Salsa. And Hydra caches the sources so even if they switch, users will still get it from there.
