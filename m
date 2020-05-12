From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 12 May 2020 04:31:52 +0000
Message-ID: <84072.rc423455652@nixpkgs.nixlore.dev>
In-Reply-To: <84072.rc412637286@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.rc412637286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r423455652
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch b/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch
> @@ -0,0 +1,30 @@
> +Call the linker with -O1 -Bsymbolic-functions.
> +
> +Based on debian/patches/link-opt.diff in the Debian package `python3`.

(Oh, and the Debian versions of the patch apply to `configure.ac`, or on older CPython versions `configure.in`, because Debian makes a point of regenerating `configure` from those.)
