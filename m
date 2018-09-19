From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 06:17:58 +0000
Message-ID: <46139.rc218679250@nixpkgs.nixlore.dev>
In-Reply-To: <46139.patch.8ee2cff3a207@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev> <46139.patch.8ee2cff3a207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#discussion_r218679250
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gnaf-loader/default.nix b/pkgs/tools/misc/gnaf-loader/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper gnused ];
> +
> +  buildInputs = with python3Packages; [ psycopg2 ];
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

follow FHS inside `$out`
