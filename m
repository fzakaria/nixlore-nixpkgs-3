From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] subsurface init at 4.5.6 and dependencies (libdivecomputer, libmarble-ssrf, libgit2 @ 0.23.2)
Date: Fri, 11 Nov 2016 14:19:03 +0000
Message-ID: <20311.rc87594132@nixpkgs.nixlore.dev>
In-Reply-To: <20311.rc87487952@nixpkgs.nixlore.dev>
References: <20311@nixpkgs.nixlore.dev> <20311.rc87487952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20311#discussion_r87594132
X-GitHub-Login: mguentner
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

This is a copy of git2/default.nix @ ab15a62c68bf7bf3b02e3bab00d121cc1426733c
I am happy to change that but since 0.23.nix is only a temporary solution for _subsurface_ I don't think it's worth the effort.
