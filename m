From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-design-icons: init at 3.2.89
Date: Sat, 29 Dec 2018 21:59:46 +0000
Message-ID: <52969.rc244513627@nixpkgs.nixlore.dev>
In-Reply-To: <52969.rc244511902@nixpkgs.nixlore.dev>
References: <52969@nixpkgs.nixlore.dev> <52969.rc244511902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52969#discussion_r244513627
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/material-design-icons/default.nix b/pkgs/data/fonts/material-design-icons/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "Templarian";
> +    repo   = "MaterialDesign-Webfont";
> +    rev    = "v${version}";
> +    sha256 = "1rxaiiij96kqncsrlkyp109m36v28cgxild7z04k4jh79fvmhjvn";
> +  };
> +
> +  buildCommand = ''

Repo has no Makefile, so I think it should be `installPhase` instead as the default implementation executes `make install`
