From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glpaper: init at unstable-2020-03-30
Date: Tue, 12 May 2020 18:35:24 +0000
Message-ID: <87689.rc423949564@nixpkgs.nixlore.dev>
In-Reply-To: <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
References: <87689@nixpkgs.nixlore.dev> <87689.patch.4d00d0aff307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87689#discussion_r423949564
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glpaper/default.nix b/pkgs/development/tools/glpaper/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  src = fetchhg {
> +    url = "https://hg.sr.ht/~scoopta/glpaper";
> +    rev = "a95db77088dfb5636a87f3743fc9b5eca70c1ae2";
> +    sha256 = "04y12910wvhy4aqx2sa63dy9l6nbs7b77yqpdhc96x2b3mgzgjfs";
> +  };
> +
> +  nativeBuildInputs = [ meson ninja pkgconfig ];

In new expressions, `pkg-config` should be used instead of the `pkgconfig` alias.
