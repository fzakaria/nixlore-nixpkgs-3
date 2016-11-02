From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Lv2libs
Date: Wed, 02 Nov 2016 13:00:47 +0000
Message-ID: <20037.rc86135073@nixpkgs.nixlore.dev>
In-Reply-To: <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
References: <20037@nixpkgs.nixlore.dev> <20037.patch.5abcc7d22ad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20037#discussion_r86135073
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/lv2/lv2-git.nix b/pkgs/development/libraries/audio/lv2/lv2-git.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "http://lv2plug.in/git/cgit.cgi/lv2.git";
> +    rev = "b36868f3b96a436961c0c51b5b2dd71d05da9b12";
> +    sha256 = "1sx39j0gary2nayzv7xgqcra7z1rcw9hrafkji05aksdwf7q0pdm";
> +  };
> +
> +  buildInputs = [ gtk2 libsndfile pkgconfig python ];
> +
> +  configurePhase = "python waf configure --prefix=$out";

${python.interpreter}
