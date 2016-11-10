From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Thu, 10 Nov 2016 21:21:30 +0000
Message-ID: <20311.rc87487952@nixpkgs.nixlore.dev>
In-Reply-To: <20311.patch.2e15a8f2dde5@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.patch.2e15a8f2dde5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87487952
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/0.23.nix b/pkgs/development/libraries/git2/0.23.nix
> @@ -0,0 +1,27 @@
> [...]
> +    description = "the Git linkable library";
> +    homepage = http://libgit2.github.com/;
> +    license = stdenv.lib.licenses.gpl2;
> +    platforms = with stdenv.lib.platforms; all;
> +  };
> +} // stdenv.lib.optionalAttrs (!stdenv.isLinux) {
> +  NIX_LDFLAGS = "-liconv";
> +  propagatedBuildInputs = [ libiconv ];

I would prefer to have these in the main set like `NIX_LDFLAGS = lib.optional (!stdenv.isLinux) "-liconv` and similar for the `propagatedBuildInputs`.
