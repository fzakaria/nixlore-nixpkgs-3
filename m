From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bliss package
Date: Wed, 04 Jul 2018 09:49:51 +0000
Message-ID: <42897.rc200070934@nixpkgs.nixlore.dev>
In-Reply-To: <42897.patch.e3ea68595715@nixpkgs.nixlore.dev>
References: <42897@nixpkgs.nixlore.dev> <42897.patch.e3ea68595715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42897#discussion_r200070934
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  blissPatch = fetchurl {
> +    url = "http://scip.zib.de/download/bugfixes/scip-5.0.1/bliss-0.73.patch";
> +    sha256 = "815868d6586bcd49ff3c28e14ccb536d38b2661151088fe08187c13909c5dab0";
> +  };
> +
> +  nativeBuildInputs = [ unzip doxygen ];
> +
> +  patches = [ blissPatch ];

I'd prefer to have the patch here directly (`patches = [ (fetchurl { ...`). Because `blissPatch` would be passed to the builder which doesn't use it. If you do want to assign variables, use a `let in` at the beginning
