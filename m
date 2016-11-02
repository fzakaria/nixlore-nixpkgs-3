From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add jackline and (updated) ocaml-dependencies
Date: Wed, 02 Nov 2016 13:49:38 +0000
Message-ID: <20090.rc86144317@nixpkgs.nixlore.dev>
In-Reply-To: <20090.patch.0c8859fd17eb@nixpkgs.nixlore.dev>
References: <20090@nixpkgs.nixlore.dev> <20090.patch.0c8859fd17eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20090#discussion_r86144317
X-GitHub-Login: Profpatsch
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

Is there no way to give ocaml a library/executable path?
