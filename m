From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sun, 29 Dec 2019 00:59:17 +0000
Message-ID: <74821.rc361820947@nixpkgs.nixlore.dev>
In-Reply-To: <74821.rc361782255@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.rc361782255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361820947
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
> @@ -1,20 +1,24 @@
> [...]
> -    url = "https://github.com/mirage/ocaml-${pname}/archive/${version}.tar.gz";
> -    sha256 = "1amb1pbm9ybpxy6190qygpj6nmbzzs2r6vx4xh5r6v89szx9rfxw";
> +    url = "https://github.com/mirage/ocaml-${pname}/archive/v${version}.tar.gz";
> +    sha256 = "1hi3v5dzg6h4qb268ch3h6v61gsc8bv21ajhb35z37v5nsdmyzbh";
>    };
>  
> -  propagatedBuildInputs = [ ppx_sexp_conv sexplib ];
> +  buildInputs = [ macaddr ounit sexplib ];

It actually isn't - see the reply to the same question in `macaddr`.
