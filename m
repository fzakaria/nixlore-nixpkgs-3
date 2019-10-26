From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha24
Date: Sat, 26 Oct 2019 21:20:21 +0000
Message-ID: <43409.rc339316282@nixpkgs.nixlore.dev>
In-Reply-To: <43409.rc205986567@nixpkgs.nixlore.dev>
References: <43409@nixpkgs.nixlore.dev> <43409.rc205986567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43409#discussion_r339316282
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  ] ++ stdenv.lib.optional stdenv.isDarwin boost ;
> +
> +  makeFlags = [ "OPT=true" "RELEASE=true" ];
> +
> +  CFLAGS = "-I${SDL2.dev}/include/SDL2";
> +
> +  installPhase = ''
> +    mkdir -p $out/keeperrl

Done. Thanks.
