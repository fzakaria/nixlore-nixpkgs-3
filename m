From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Sun, 12 Jul 2020 03:04:36 +0000
Message-ID: <88886.rc453259968@nixpkgs.nixlore.dev>
In-Reply-To: <88886.rc452714657@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.rc452714657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r453259968
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.13.nix b/pkgs/development/ocaml-modules/janestreet/0.13.nix
> @@ -417,6 +418,14 @@ rec {
> [...]
>    };
>  
> +  async_ssl = janePackage {
> +    pname = "async_ssl";
> +    useDune2 = true;
> +    hash = "0z5dbiam5k7ipx9ph4r8nqv0a1ldx1ymxw3xjxgrdjda90lmwf2k";
> +    meta.description = "Async wrappers for SSL";
> +    propagatedBuildInputs = [ async ctypes dune-configurator openssl ];

Ok, done.  Is there some guideline as to when a dependency should be in `buildInputs` and not `propagatedBuildInputs`?
