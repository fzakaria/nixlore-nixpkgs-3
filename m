From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ezxmlm: init at 1.0.2
Date: Fri, 05 Oct 2018 16:57:18 +0000
Message-ID: <47904.rc223074869@nixpkgs.nixlore.dev>
In-Reply-To: <47904.patch.88395b2a6fff@nixpkgs.nixlore.dev>
References: <47904@nixpkgs.nixlore.dev> <47904.patch.88395b2a6fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47904#discussion_r223074869
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ezxmlm/default.nix b/pkgs/development/ocaml-modules/ezxmlm/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    '';
> +    maintainers = [ maintainers.carlosdagos ];
> +    inherit (src.meta) homepage;
> +    inherit (ocaml.meta) platforms;
> +    # The license in the source does not explicitly say isc or openbsd, but
> +    # the text matches it closely:
> +    # https://en.wikipedia.org/wiki/ISC_license#OpenBSD_license
> +    license = licenses.isc;

They claim it there: https://github.com/ocaml/opam-repository/blob/master/packages/ezxmlm/ezxmlm.1.0.2/opam#L4 I think you can remove the comment.
