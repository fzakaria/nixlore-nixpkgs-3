From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.cohttp-async: init at 2.5.1
Date: Fri, 10 Jul 2020 08:56:31 +0000
Message-ID: <88886.rc452715047@nixpkgs.nixlore.dev>
In-Reply-To: <88886.patch.91337f416945@nixpkgs.nixlore.dev>
References: <88886@nixpkgs.nixlore.dev> <88886.patch.91337f416945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88886#discussion_r452715047
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/cohttp/async.nix b/pkgs/development/ocaml-modules/cohttp/async.nix
> @@ -0,0 +1,16 @@
> [...]
> +    pname = "cohttp-async";
> +    useDune2 = true;
> +    inherit (cohttp) version src meta;
> +
> +    buildInputs = [ uri ppx_sexp_conv ];
> +
> +    propagatedBuildInputs = [ async cohttp conduit-async logs magic-mime ];
> +  }

Update the `description` of the `meta` set to match the one of the OPAM package.  See here for an [example](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ocaml-modules/irmin/git.nix#L17-L19).
