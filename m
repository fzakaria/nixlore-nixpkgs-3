From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sun, 22 Jan 2017 13:51:48 +0000
Message-ID: <21822.rc97223092@nixpkgs.nixlore.dev>
In-Reply-To: <21822.rc97219431@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev> <21822.rc97219431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#discussion_r97223092
X-GitHub-Login: vbgl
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

> I refer `(ocamlPackages) ocaml ...` as casting.

This piece of syntax cannot exist alone: it must come after the `inherit` keyword. It has nothing to do with type casting; it defines some attributes. See [the nix manual](http://nixos.org/nix/manual/#idm140737318075520) for details.
