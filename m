From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 21:48:38 +0000
Message-ID: <80552.rc382276498@nixpkgs.nixlore.dev>
In-Reply-To: <80552.rc382061661@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.rc382061661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r382276498
X-GitHub-Login: jonringer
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

if it's listed in install-requires, you'll want to keep it. astropy is free to drop a dependency in the future.
