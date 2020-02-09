From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Sun, 09 Feb 2020 06:55:02 +0000
Message-ID: <73819.rc376760042@nixpkgs.nixlore.dev>
In-Reply-To: <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.patch.b5b49edae3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r376760042
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -1,20 +1,20 @@
> [...]
> -# case, we force callers to disableThreading explicitly, therefore
> -# documenting the platforms where the perl is not threaded.
> +# case, we force callers to explicitly set enableThreading to false,
> +# therefore documenting the platforms where the perl is not threaded.
>  #
>  # In the case of stdenv linux boot stage1 it's not possible to use
>  # threading because of the simpleness of the bootstrap glibc, so we
>  # use enableThreading = false there.

Makes sense to just override `enableThreading = false` in the bootstrap instead of implementing complicated logic in the package.
