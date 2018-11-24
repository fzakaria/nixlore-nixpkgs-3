From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 21:42:51 +0000
Message-ID: <50951.rc236054429@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.39d1108b8066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236054429
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pname = "Cartopy";
> +    sha256 = "0q9ckfi37cxj7jwnqnzij62vwcf4krccx576vv5lhvpgvplxjjs2";
> +  };
> +
> +  checkInputs = [ filelock mock pytest pep8 ];
> +
> +  # several tests require network connectivity: we disable them
> +  checkPhase = ''

I'm seeing a warning `"Could not set locale to English/United States. "` during the tests, so I think we should set the locale like `snug`.
