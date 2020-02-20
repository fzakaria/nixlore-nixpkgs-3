From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 22:04:28 +0000
Message-ID: <80552.rc382283755@nixpkgs.nixlore.dev>
In-Reply-To: <80552.rc382061661@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.rc382061661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r382283755
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
> @@ -6,25 +6,27 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1ce57a8792c7d5d74206d797d379de6da35d56be433ea5840c41a49f202e2fab";
> +    sha256 = "1ddwnj9vpvxkrfb45c4pwv5f5za9kn2q0040dpw2ymj2bwlpl61h";
>    };
>  
> -  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib ];
> +  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib numpy ];

There's no install requires in setup.py. But numpy is imported in various places and their own CI seems to always install it (https://github.com/astropy/astroquery/blob/7fa89014d2743028f4263473b5b0343e0e6400a4/.travis.yml). Please advice.
