From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-angstrom: init at 0.3.0
Date: Sat, 18 Feb 2017 08:08:35 +0000
Message-ID: <22921.rc101887956@nixpkgs.nixlore.dev>
In-Reply-To: <22921.patch.6809c9319d5b@nixpkgs.nixlore.dev>
References: <22921@nixpkgs.nixlore.dev> <22921.patch.6809c9319d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22921#discussion_r101887956
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1x9pvy5vw98ns4pspj7i10pmgqyngn4v4cdlz5pbvwbrpwpn090q";
> +  };
> +
> +  createFindlibDestdir = true;
> +
> +  buildInputs = [ ocaml ocaml_oasis findlib ocplib-endian ];
> +  propagatedBuildInputs = [ result cstruct ];
> +

`ocplib-endian` is already propagated by `cstruct`, so not needed here.
