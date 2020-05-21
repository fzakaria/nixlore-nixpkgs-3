From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Thu, 21 May 2020 19:52:59 +0000
Message-ID: <88475.rc428878124@nixpkgs.nixlore.dev>
In-Reply-To: <88475@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#discussion_r428878124
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/crowbar/default.nix b/pkgs/development/ocaml-modules/crowbar/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev    = "v${version}";
> +    sha256 = "0wjfc9irvirfkic32ivvj6qb7r838w08b0d3vmngigbjpjyc9b14";
> +  };
> +
> +  minimumOCamlVersion = "4.08";
> +
> +  propagatedBuildInputs = [ ocplib-endian cmdliner afl-persistent ];
> +  checkInputs = [ calendar xmldiff fpath pprint uutf uunf uucp ];

I believe that `xmldiff` is not maintained. I seems better to just disable one test (e.g., `rm -rf examples/xmldiff/`) instead of packaging an old version of `xmlm` etc.
