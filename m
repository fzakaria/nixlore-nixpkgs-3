From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 13:27:32 +0000
Message-ID: <21822.rc97222593@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97219431@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97222593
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

> This change adds two attributes to the argument of mkDerivation these two attributes are never used. So I wonder why you define them.

I assumed this is necessary because of https://github.com/NixOS/nixpkgs/pull/21822/files#diff-036410e9211b4336186fc613f7200b12L16966. But it looks like defining it in `let` is sufficient for coq-modules to get the right version of camlp5 (`coq.camlp5`).

> BTW, what do you call “casted”?

I refer `(ocamlPackages) ocaml ...` as casting (nonstandard terminology, but it sure looks like type casting).
