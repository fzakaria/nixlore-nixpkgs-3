From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ocamlPackages.gnuplot:_0.5.3_=E2=86=92_0.7?=
Date: Thu, 26 Mar 2020 08:07:03 +0000
Message-ID: <83402.rc398380279@nixpkgs.nixlore.dev>
In-Reply-To: <83402.rc398314042@nixpkgs.nixlore.dev>
References: <83402@nixpkgs.nixlore.dev> <83402.rc398314042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83402#discussion_r398380279
X-GitHub-Login: vbgl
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

I’ve split the line and added a comment to justify it. Maybe worth reporting the issue upstream.
