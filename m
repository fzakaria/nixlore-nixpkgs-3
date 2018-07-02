From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add bliss package
Date: Mon, 02 Jul 2018 23:12:47 +0000
Message-ID: <42897.rc199645582@nixpkgs.nixlore.dev>
In-Reply-To: <42897.patch.e3ea68595715@nixpkgs.nixlore.dev>
References: <42897@nixpkgs.nixlore.dev> <42897.patch.e3ea68595715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42897#discussion_r199645582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/bliss/default.nix b/pkgs/applications/science/math/bliss/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    url = "http://scip.zib.de/download/bugfixes/scip-5.0.1/bliss-0.73.patch";
> +    sha256 = "815868d6586bcd49ff3c28e14ccb536d38b2661151088fe08187c13909c5dab0";
> +  };
> +  src = [ blissSrc blissPatch ];
> +
> +  nativeBuildInputs = [ unzip doxygen ];
> +
> +  unpackCmd = ''

this shouldn't be needed - unzip has a hook to do this.
