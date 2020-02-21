From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] comby: init at 0.12.1
Date: Fri, 21 Feb 2020 14:35:57 +0000
Message-ID: <76828.rc382614025@nixpkgs.nixlore.dev>
In-Reply-To: <76828.patch.b5bdc1dbaac7@nixpkgs.nixlore.dev>
References: <76828@nixpkgs.nixlore.dev> <76828.patch.b5bdc1dbaac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76828#discussion_r382614025
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/hack_parallel/default.nix b/pkgs/development/ocaml-modules/hack_parallel/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "hack-parallel";
> +    rev = "v${version}";
> +    sha256 = "051hbnj4lvvfdb3vs14apl7kwpdn9rbalnllfdc4xnhv3rzzxsyk";
> +  };
> +
> +  buildInputs = [ core ppx_deriving ppxlib sexplib ];
> +
> +  patches = [ ./dune-static-libs.patch ];

Nitpick: technically it's a diff, not a patch :) Compare:

- https://github.com/NixOS/nixpkgs/commit/228627d50e1be526aa87a97c282ecf9dcbacc6eb.diff
- https://github.com/NixOS/nixpkgs/commit/228627d50e1be526aa87a97c282ecf9dcbacc6eb.patch.
