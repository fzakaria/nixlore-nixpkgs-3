From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ber_metaocaml: (re)init at 104
Date: Sat, 09 Dec 2017 06:43:31 +0000
Message-ID: <32494.rc155914905@nixpkgs.nixlore.dev>
In-Reply-To: <32494.patch.08dfb9567320@nixpkgs.nixlore.dev>
References: <32494@nixpkgs.nixlore.dev> <32494.patch.08dfb9567320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32494#discussion_r155914905
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml-104.nix b/pkgs/development/compilers/ocaml/ber-metaocaml-104.nix
> @@ -7,52 +7,70 @@ let
> [...]
> +                                      "-x11include" x11inc ];
> +
> +  dontStrip = true;
> +  buildInputs = [ncurses] ++ optionals useX11 [ libX11 xproto ];
>    installFlags = "-i";
>    installTargets = "install"; # + optionalString useNativeCompilers " installopt";
>    prePatch = ''
>      CAT=$(type -tp cat)

Is this `CAT` variable used anywhere? If not, you may drop the full `prePatch` attribute.
