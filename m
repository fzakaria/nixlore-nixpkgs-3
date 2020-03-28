From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flips: init at unstable-2020-10-02
Date: Sat, 28 Mar 2020 23:36:43 +0000
Message-ID: <82860.rc399722660@nixpkgs.nixlore.dev>
In-Reply-To: <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
References: <82860@nixpkgs.nixlore.dev> <82860.patch.e22e2a508036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82860#discussion_r399722660
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/flips/default.nix b/pkgs/tools/compression/flips/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "24e6c77eb8d1ed6d0eb6da400c67ea229eca2278";
> +    sha256 = "17b9mbpj59w6n5nin9g98rz4q9nz42m5wdir53jaw8cglz9xmsyp";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ gtk3 ];
> +
> +  installPhase = ''

The upstream `Makefile` has an `install` rule, does it not work? It looks like it should work.
