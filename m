From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.gnuplot:_0.5.3_=E2=86=92_0.7?=
Date: Thu, 26 Mar 2020 04:40:10 +0000
Message-ID: <83402.rc398314042@nixpkgs.nixlore.dev>
In-Reply-To: <83402.patch.bb1a032a7136@nixpkgs.nixlore.dev>
References: <83402@nixpkgs.nixlore.dev> <83402.patch.bb1a032a7136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83402#discussion_r398314042
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocaml-r/default.nix b/pkgs/development/ocaml-modules/ocaml-r/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "pveber";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "09gljccwjsw9693m1hm9hcyvgp3p2fvg3cfn18yyidpc2f81a4fy";
> +  };
> +
> +  preConfigure = ''
> +    substituteInPlace stubgen/stubgen.ml --replace 'failwithf "not supported: %s" name ()' 'sprintf "(* not supported: %s *)" name'

nit: this line is too long
