From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.alcotest: 0.4.5 -> 0.7.2
Date: Mon, 14 Nov 2016 16:25:18 +0000
Message-ID: <20404.rc87835925@nixpkgs.nixlore.dev>
In-Reply-To: <20404.patch.66b9602a2fb6@nixpkgs.nixlore.dev>
References: <20404@nixpkgs.nixlore.dev> <20404.patch.66b9602a2fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20404#discussion_r87835925
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/fmt/default.nix b/pkgs/development/ocaml-modules/fmt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  buildInputs = [ ocaml findlib ocamlbuild opam topkg cmdliner ];
> +
> +  inherit (topkg) buildPhase;
> +
> +  createFindlibDestdir = true;
> +
> +  installPhase = ''

It would probably be cool, if you could inherit a opam-installer `installPhase` as well.
