From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] satysfi: init at 2018-03-07
Date: Sun, 11 Mar 2018 04:23:17 +0000
Message-ID: <36428.rc173642874@nixpkgs.nixlore.dev>
In-Reply-To: <36428.rc173634069@nixpkgs.nixlore.dev>
References: <36428@nixpkgs.nixlore.dev> <36428.rc173634069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36428#discussion_r173642874
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/satysfi/default.nix b/pkgs/tools/typesetting/satysfi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      repo = "SATySFi";
> +      rev = "a050ec0906d083682c630b0dea68887415b5f53d";
> +      sha256 = "12bhl7s2kc02amr8rm71pihj203f2j15y5j0kz3swgsw0gqh81gv";
> +      fetchSubmodules = true;
> +    };
> +    buildInputs = [ findlib menhir ppx_deriving uutf result core_kernel bitv
> +      batteries yojson camlimages ];
> +    nativeBuildInputs = [ ocaml ocamlbuild ];

I guessed ocaml and ocamlbuild were only needed at build time. So this should all be in buildInputs?
