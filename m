From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient_halide: init at 2018-08-31
Date: Sun, 23 Sep 2018 08:14:12 +0000
Message-ID: <46349.rc219691547@nixpkgs.nixlore.dev>
In-Reply-To: <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
References: <46349@nixpkgs.nixlore.dev> <46349.patch.d8e305616dda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46349#discussion_r219691547
X-GitHub-Login: nlewo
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

Not needed anymore :)
