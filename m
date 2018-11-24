From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.affine: init at 2.2.1
Date: Sat, 24 Nov 2018 04:21:52 +0000
Message-ID: <50951.rc236031933@nixpkgs.nixlore.dev>
In-Reply-To: <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
References: <50951@nixpkgs.nixlore.dev> <50951.patch.46aedcafb39d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50951#discussion_r236031933
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0c5vp20ln15i9604qxpaah98gjyr273j9hfxdjzlr3gyf65as6c3";
> +  };
> +
> +  propagatedBuildInputs = [ gdal numpy affine cligj click-plugins snuggs ];
> +
> +  # Test data files are not included in the package
> +  doCheck = false;

The tests are available if we fetch from the github repo.

We can use `fetchFromGitHub`.
