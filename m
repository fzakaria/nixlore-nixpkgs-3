From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackage.ppx_import: init at 1.1
Date: Sat, 05 Nov 2016 11:43:08 +0000
Message-ID: <20164.rc86663228@nixpkgs.nixlore.dev>
In-Reply-To: <20164.rc86661215@nixpkgs.nixlore.dev>
References: <20164@nixpkgs.nixlore.dev> <20164.rc86661215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20164#discussion_r86663228
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_import/default.nix b/pkgs/development/ocaml-modules/ppx_import/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "1hfvbc81dg58q7kkpn808b3j0xazrqfrr4v71sd1yvmnk71wak6k";
> +  };
> +
> +  hasSharedObjects = true;
> +
> +  buildInputs = [ cppo ounit ppx_deriving opam ];
> +  propagatedBuildInputs = [ ppx_tools result ];
> +

That was the part I did without really understanding, just following closely what was done for `ppx_deriving`. I've removed it now and it does not seem to pose any problem. I've also a doubt on the usefulness of `hasSharedObjects = true;`. I've not tested it without it however.
