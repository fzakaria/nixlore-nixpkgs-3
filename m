From: "KentJames" <KentJames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add astropy to nixpkgs.
Date: Wed, 07 Jun 2017 13:48:12 +0000
Message-ID: <26444.rc120629554@nixpkgs.nixlore.dev>
In-Reply-To: <26444.rc120591245@nixpkgs.nixlore.dev>
References: <26444@nixpkgs.nixlore.dev> <26444.rc120591245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26444#discussion_r120629554
X-GitHub-Login: KentJames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy/default.nix b/pkgs/development/python-modules/astropy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    name = "${pname}-${version}";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "ed093e033fcbee5a3ec122420c3376f8a80f74663214560727d3defe82170a99";
> +  };
> +  doCheck = false;
> +  buildInputs = [ numpy ];

I've also added python, h5py, and scipy to propagatedBuildInputs. 

Pandas and matplotlib have been left out, because I am still having problems getting them to build on Darwin.
