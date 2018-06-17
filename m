From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sun, 17 Jun 2018 10:44:23 +0000
Message-ID: <42122.rc195925161@nixpkgs.nixlore.dev>
In-Reply-To: <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev> <42122.patch.49008f9c71ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#discussion_r195925161
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-reader/default.nix b/pkgs/development/guile-modules/guile-reader/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  GUILE_SITE="${guile-lib}/share/guile/site";
> +
> +  preConfigure = ''
> +    configureFlags="$configureFlags --with-guilemoduledir=$out/share/guile/site"
> +  '';
> +
> +  doCheck = false;

Please comment why the tests fail.
