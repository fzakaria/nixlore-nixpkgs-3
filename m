From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 13:53:58 +0000
Message-ID: <42122.rc197612668@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r197612668
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ gperf guile guile-lib libffi ];
> +
> +  GUILE_SITE="${guile-lib}/share/guile/site";
> +
> +  preConfigure = ''
> +    configureFlags="$configureFlags --with-guilemoduledir=$out/share/guile/site"

If it is make package, you can just use https://github.com/NixOS/nixpkgs/blob/19ef534fbb044f2b95e0043c6e0f8b582d94952b/pkgs/desktops/gnome-3/misc/gpaste/default.nix#L18
