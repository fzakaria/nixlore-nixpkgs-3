From: "rixed" <rixed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lacaml: init at 11.0.3
Date: Wed, 27 Mar 2019 14:52:18 +0000
Message-ID: <57954.rc269603678@nixpkgs.nixlore.dev>
In-Reply-To: <57954.patch.64055759eef0@nixpkgs.nixlore.dev>
References: <57954@nixpkgs.nixlore.dev> <57954.patch.64055759eef0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57954#discussion_r269603678
X-GitHub-Login: rixed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lacaml/default.nix b/pkgs/development/ocaml-modules/lacaml/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "1aflg07cc9ak9mg1cr0qr368c9s141glwlarl5nhalf6hhq7ibcb";
> +  };
> +
> +  buildInputs =
> +    [ ocaml findlib dune base stdio liblapack blas ] ++
> +    stdenv.lib.optionals stdenv.isDarwin
> +      [ darwin.apple_sdk.frameworks.Accelerate ];
> +

@vbgl: shouldn't liblapack and blas be listed in propagatedBuildInputs instead?
