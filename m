From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mahotas: fix build, move expression
Date: Tue, 11 Sep 2018 00:51:31 +0000
Message-ID: <46368.rc216517668@nixpkgs.nixlore.dev>
In-Reply-To: <46368.rc216131879@nixpkgs.nixlore.dev>
References: <46368@nixpkgs.nixlore.dev> <46368.rc216131879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46368#discussion_r216517668
X-GitHub-Login: luispedro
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

Thanks guys for all this work. I have just moved jobs, so I don't have as easy of a setup to test this ATM, but since you opened an issue on the main mahotas tracker it won't get lost.
