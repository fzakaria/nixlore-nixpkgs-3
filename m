From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 11:26:01 +0000
Message-ID: <53734.rc311501508@nixpkgs.nixlore.dev>
In-Reply-To: <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.patch.3f2ba625d676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311501508
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +    repo = "noweb";
> +    rev = "v${builtins.replaceStrings ["."] ["_"] version}";
> +    sha256 = "1160i2ghgzqvnb44kgwd6s3p4jnk9668rmc15jlcwl7pdf3xqm95";
>    };
> +
> +  outputs = [ "out" "tex" ];
> +
> +  nativeBuildInputs = [ gcc groff ] ++ stdenv.lib.optionals (!isNull icon-lang) [ icon-lang ];

Is `gcc` actually required here?
