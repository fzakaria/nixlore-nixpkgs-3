From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.anonip: init at 1.0.0
Date: Thu, 11 Jul 2019 16:00:02 +0000
Message-ID: <64628.rc302623496@nixpkgs.nixlore.dev>
In-Reply-To: <64628.rc302616776@nixpkgs.nixlore.dev>
References: <64628@nixpkgs.nixlore.dev> <64628.rc302616776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64628#discussion_r302623496
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anonip/default.nix b/pkgs/development/python-modules/anonip/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "Anonip";
> +    rev = "v${version}";
> +    sha256 = "0y5xqivcinp6pwx4whc8ca1n2wxrvff7a2lpbz2dhivilfanmljs";
> +  };
> +
> +  propagatedBuildInputs = lib.optionals isPy27 [ ipaddress ];
> +
> +  doCheck = true;

we're removing it because it's default `true` btw
