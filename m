From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Thu, 03 Nov 2016 11:38:27 +0000
Message-ID: <20090.rc86325147@nixpkgs.nixlore.dev>
In-Reply-To: <20090.rc86144317@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.rc86144317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86325147
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ptime/default.nix b/pkgs/development/ocaml-modules/ptime/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  propagatedBuildInputs = [ result ];
> +
> +  buildPhase = ''
> +    # this is a tiny hack to make #use "topfind" work.
> +    # the hack used in ocamlPackage.containers didn't work here…
> +    ln -s ${mkpath findlib}/topfind topfind
> +    ocaml pkg/pkg.ml build --with-js_of_ocaml false

Fixed. It is possible with `-I` as @vbgl pointed out earlier.
