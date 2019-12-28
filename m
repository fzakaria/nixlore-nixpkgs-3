From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.conduit: 1.0.0 -> 1.4.0 and dependencies
Date: Sat, 28 Dec 2019 07:43:02 +0000
Message-ID: <74821.rc361782188@nixpkgs.nixlore.dev>
In-Reply-To: <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
References: <74821@nixpkgs.nixlore.dev> <74821.patch.fa169a8f0522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74821#discussion_r361782188
X-GitHub-Login: vbgl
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

`macaddr` should be propagated.
