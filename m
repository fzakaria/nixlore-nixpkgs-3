From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-uutf: 0.9.3 -> 0.9.4
Date: Sat, 05 Nov 2016 11:15:09 +0000
Message-ID: <20169.rc86662821@nixpkgs.nixlore.dev>
In-Reply-To: <20169.rc86661340@nixpkgs.nixlore.dev>
References: <20169@nixpkgs.nixlore.dev> <20169.rc86661340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20169#discussion_r86662821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/uutf/default.nix b/pkgs/development/ocaml-modules/uutf/default.nix
> @@ -1,32 +1,38 @@
> [...]
>  
>    createFindlibDestdir = true;
>  
>    unpackCmd = "tar xjf $src";
>  
> -  buildPhase = "./pkg/build true";
> +  buildPhase = ''
> +    ocaml pkg/git.ml

It's taken from [here](https://github.com/ocaml/opam-repository/blob/master/packages/uutf/uutf.0.9.4/opam#L18)
