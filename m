From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Sun, 09 Sep 2018 20:51:24 +0000
Message-ID: <46368.rc216169775@nixpkgs.nixlore.dev>
In-Reply-To: <46368.rc216131879@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.rc216131879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216169775
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mahotas/default.nix b/pkgs/development/python-modules/mahotas/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "luispedro";
> +    repo = "mahotas";
> +    rev = "v${version}";
> +    sha256 = "1d2hciag5sxw00qj7qz7lbna477ifzmpgl0cv3xqzjkhkn5m4d7r";
> +  };
> +
> +  patches = [ ./disable-impure-tests.patch ];

It seems like he's not very active on github recently, so maybe its better to open an issue on the project instead. Then you can link the issue in a comment and explain that the failures are transient and we can get this merged.
