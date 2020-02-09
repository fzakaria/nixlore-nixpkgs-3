From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Sun, 09 Feb 2020 22:47:45 +0000
Message-ID: <73819.rc376823090@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc376760042@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc376760042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r376823090
X-GitHub-Login: knl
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

Agree. One should assume perl can do multithreading on every platform, and then override where it's not possible. I don't know any platform where perl can't run multithreaded, given a sane libc.
