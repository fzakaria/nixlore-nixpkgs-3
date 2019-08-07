From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 06:41:19 +0000
Message-ID: <53734.rc311389931@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc283019631@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc283019631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311389931
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +    description = "A simple, extensible literate-programming tool";
> +    homepage = https://www.cs.tufts.edu/~nr/noweb;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ yurrriq ];
> +    platforms = with platforms; linux ++ darwin;
>    };
> -}
> +}; in noweb // { pkgs = [ noweb.tex ]; }

This should probably be done using `passthru.pkgs = [ noweb.tex ];` instead. Otherwise I'm assuming it will not be preserved if someone overrides the derivation.
