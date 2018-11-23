From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient_halide: init at 2018-08-31
Date: Fri, 23 Nov 2018 04:05:21 +0000
Message-ID: <46349.rc235844155@nixpkgs.nixlore.dev>
In-Reply-To: <46349.rc219691547@nixpkgs.nixlore.dev>
References: <46349@nixpkgs.nixlore.dev> <46349.rc219691547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46349#discussion_r235844155
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gradient-halide/default.nix b/pkgs/development/compilers/gradient-halide/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  # No install target for cmake available.
> +  # Calling install target in Makefile causes complete rebuild
> +  # and the library rpath is broken, because libncursesw.so.6 is missing.
> +  # Another way is using "make halide_archive", but the tarball is not easy
> +  # to disassemble.
> +  installPhase = ''
> +    find

I don't exactly understand your comment.  The default installPhase doesn't install things correctly; did you have some alternative in mind?
