From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Multithreaded perl on darwin
Date: Mon, 10 Feb 2020 08:44:27 +0000
Message-ID: <73819.rc376925677@nixpkgs.nixlore.dev>
In-Reply-To: <73819.rc376760042@nixpkgs.nixlore.dev>
References: <73819@nixpkgs.nixlore.dev> <73819.rc376760042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73819#discussion_r376925677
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

The comment is correct. Bootstrap doesn't provide `glibc/libpthread_nonshared.a`, so the perl there has to be with threading disabled. The rest of the comment just states that in the final stdenv we'll get a different perl, this time with threading enabled. Actually, up to this PR, the comment was incorrect :)
