From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 12:49:21 +0000
Message-ID: <21822.rc97221844@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97219431@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97221844
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/coq/HEAD.nix b/pkgs/applications/science/logic/coq/HEAD.nix
> @@ -1,31 +1,34 @@
> [...]
>  in
>  
>  stdenv.mkDerivation {
>    name = "coq-${version}";
>  
>    inherit coq-version;
> -  inherit ocaml camlp5;
> +  inherit ocaml findlib lablgtk camlp5;

There are several ways to specify the scope (in all-packages.nix, in the let clause, or casted in inherit and buildInputs), I picked the `let` option because it is most localized within each packages nix file. If it were to be casted in inherit and buildInputs it'd be too verbose.
