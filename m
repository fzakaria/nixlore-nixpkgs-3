From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocplib-json-typed: init at 0.4
Date: Wed, 12 Oct 2016 08:59:52 +0000
Message-ID: <18779.rc82962885@nixpkgs.nixlore.dev>
In-Reply-To: <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
References: <18779@nixpkgs.nixlore.dev> <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18779#discussion_r82962885
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix b/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/OCamlPro/ocplib-json-typed.git";
> +    rev = "09225b02e0cb9cb16868acc7c35ae1b4fc6daafb";
> +    sha256 = "0nk68qzl953pkahvg92xshn9ax218sd5fz8rxb3nwa1qsjd0dimz";
> +  };
> +
> +  buildInputs = [ ocaml findlib ocplib-endian uri];

`uri` should be in `propagatedBuildInputs`.
