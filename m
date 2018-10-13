From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.scikit-bio: init at 0.5.4
Date: Sat, 13 Oct 2018 07:51:49 +0000
Message-ID: <48190.rc224952853@nixpkgs.nixlore.dev>
In-Reply-To: <48190.patch.83e60a03a027@nixpkgs.nixlore.dev>
References: <48190@nixpkgs.nixlore.dev> <48190.patch.83e60a03a027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48190#discussion_r224952853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdmedians/default.nix b/pkgs/development/python-modules/hdmedians/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "hdmedians";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "230f80e064d905c49a1941af1b7e806e2f22b3c9a90ad5c21fd17d72636ea277";
> +  };
> +
> +  buildInputs = [ nose cython ];

nose is a test runner and should go into `checkInputs`
