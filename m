From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.astroquery 0.3.10 -> 0.4
Date: Thu, 20 Feb 2020 15:24:06 +0000
Message-ID: <80552.rc382070077@nixpkgs.nixlore.dev>
In-Reply-To: <80552.patch.83ed0773e640@nixpkgs.nixlore.dev>
References: <80552@nixpkgs.nixlore.dev> <80552.patch.83ed0773e640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80552#discussion_r382070077
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
> @@ -6,25 +6,27 @@
> [...]
>  
> -  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib ];
> +  propagatedBuildInputs = [ astropy requests keyring beautifulsoup4 html5lib numpy ];
>  
>    nativeBuildInputs = [ astropy-helpers ];
>  
> -  checkInputs = [ pytest pytest-astropy ];
> +  checkInputs = [ pytest pytest-astropy pytest-astropy-header ];

`pytest-astropy` is a meta-package that installs all the dependencies used by astropy affiliated packages for testing. The latest version of `pytest-astropy` depends on `pytest-astropy-header`, but the version we have in `nixpkgs` is outdated. Instead of listing `pytest-astropy-header` here, it would be better to upgrade `pytest-astropy` in `nixpkgs`.
