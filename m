From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Fri, 10 Jul 2020 08:56:46 +0000
Message-ID: <88886.rc452715203@nixpkgs.nixlore.dev>
In-Reply-To: <88886.patch.91337f416945@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.patch.91337f416945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r452715203
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/conduit/async.nix b/pkgs/development/ocaml-modules/conduit/async.nix
> @@ -0,0 +1,15 @@
> [...]
> +	pname = "conduit-async";
> +	useDune2 = true;
> +	inherit (conduit) version src meta;
> +
> +	buildInputs = [ ppx_sexp_conv ];
> +
> +	propagatedBuildInputs = [ async async_ssl conduit ];
> +}

Also update the `description` here.
