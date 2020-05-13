From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Wed, 13 May 2020 04:44:14 +0000
Message-ID: <84072.rc424169231@nixpkgs.nixlore.dev>
In-Reply-To: <84072.rc412637286@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.rc412637286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r424169231
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch b/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch
> @@ -0,0 +1,30 @@
> +Call the linker with -O1 -Bsymbolic-functions.
> +
> +Based on debian/patches/link-opt.diff in the Debian package `python3`.

Mmm, that's a good consideration. On that score, I think actually sources is more dependable -- it isn't the live repository for active releases, rather is meant as a permanent archive for studying long-term history. It has all Debian releases going back to 2.0 "hamm", released in 1998:
https://sources.debian.org/stats/

These patches are probably pretty stable in their URLs on Salsa, too. But they could go away -- the package's maintainer, or a future new maintainer, could move its development to some other repo and remove this one. If it's simply moved within Salsa there'd probably be a redirect, but they could also move it to some other Git hosting service or even something else. Anything the particular maintainer finds convenient for ongoing development would be seen as 100% OK from a Debian perspective.
