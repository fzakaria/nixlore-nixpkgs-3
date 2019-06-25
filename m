From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pycategories: init at 1.2.0
Date: Tue, 25 Jun 2019 10:55:12 +0000
Message-ID: <63503.rc297127631@nixpkgs.nixlore.dev>
In-Reply-To: <63503.rc295560650@nixpkgs.nixlore.dev>
References: <63503@nixpkgs.nixlore.dev> <63503.rc295560650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63503#discussion_r297127631
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycategories/default.nix b/pkgs/development/python-modules/pycategories/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vkza285jr2qzzq6bnyas93xx6my8rn3smc3vsdwa6kxx660l96w";
> +  };
> +
> +  nativeBuildInputs = [ pytestrunner ];
> +  buildInputs = [ (import ./infix.nix { inherit buildPythonPackage lib fetchPypi; }) ];

I am now adding `infix` via `callPackage` and added it and `pytestrunner` via `propagatedBuildInputs`.
