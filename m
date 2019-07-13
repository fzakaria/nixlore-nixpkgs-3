From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spago: init at 0.8.5.0
Date: Sat, 13 Jul 2019 18:27:53 +0000
Message-ID: <64704.rc303214412@nixpkgs.nixlore.dev>
In-Reply-To: <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
References: <64704@nixpkgs.nixlore.dev> <64704.patch.df32807154ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64704#discussion_r303214412
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/spago/default.nix b/pkgs/development/web/spago/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      sha256 = "0a6s4xpzdvbyh16ffcn0qsc3f9q15chg0qfaxhrgc8a7qg84ym5n";
> +    }
> +    else pkgs.fetchurl {
> +      url = "https://github.com/spacchetti/spago/releases/download/0.8.5.0/linux.tar.gz";
> +      sha256 = "0r66pmjfwv89c1h71s95nkq9hgbk7b8h9sk05bfmhsx2gprnd3bq";
> +    };
> +
> +  buildInputs = [ pkgs.gmp pkgs.zlib pkgs.ncurses5 pkgs.stdenv.cc.cc.lib ];

unsure about the c compiler library package, perhaps this should be a native build input?
