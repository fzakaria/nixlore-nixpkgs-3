From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile: build and install documentation (self test)
Date: Wed, 06 Mar 2019 09:26:49 +0000
Message-ID: <56873.rc262855309@nixpkgs.nixlore.dev>
In-Reply-To: <56873.patch.b08408566d4e@nixpkgs.nixlore.dev>
References: <56873@nixpkgs.nixlore.dev> <56873.patch.b08408566d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56873#discussion_r262855309
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -40,15 +41,31 @@ stdenv.mkDerivation rec {
> [...]
> +      gentium
> +      gentium-book-basic
> +      dejavu_fonts
> +    ];
> +  };
> +
> +  buildPhase = ''
> +   make all documentation/developers.pdf documentation/sile.pdf

Sorry I forgot that comment: What about putting it in `postBuild`? That would leave the nix-magic of the buildPhase intact.
```
postBuild = ''
  make documentation/developers.pdf documentation/sile.pdf
'';
```
