From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Tue, 23 Oct 2018 22:28:02 +0000
Message-ID: <48926.rc227587603@nixpkgs.nixlore.dev>
In-Reply-To: <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev> <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926#discussion_r227587603
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -1,74 +1,18 @@
> [...]
> +  derivation with the appropriate setupHook. Note that we cannot add an
> +  SO_NEEDED entry directly to the library, since the license prevents
> +  modification.
> +*/
> +let
>    version = "${date}.${rel}";
>    date = "2019.0";
>    rel = "117";

If you look at this in split view with whitespace ignored, I didn't really change much; it's just that there's a `let ... in ...` in this file now, so the indentation is different.
