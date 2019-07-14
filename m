From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtutilities: init at 5.13.0
Date: Sun, 14 Jul 2019 17:42:18 +0000
Message-ID: <64570.rc303254263@nixpkgs.nixlore.dev>
In-Reply-To: <64570.rc303213306@nixpkgs.nixlore.dev>
References: <64570@nixpkgs.nixlore.dev> <64570.rc303213306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64570#discussion_r303254263
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Martchus";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "03drxwpr3xdh4hm8pkd5mhjs0mzhz6634ldyq78pml39ciqm51nl";
> +  };
> +
> +  buildInputs = [ qt5.qtbase cpp-utilities ];

You need to add `qtbase` and `qttools` to the formal function arguments at the top
