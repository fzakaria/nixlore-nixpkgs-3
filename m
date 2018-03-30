From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Fri, 30 Mar 2018 06:11:51 +0000
Message-ID: <38022.rc178238223@nixpkgs.nixlore.dev>
In-Reply-To: <38022.rc178236683@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.rc178236683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r178238223
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/OWSLib/default.nix b/pkgs/development/python-modules/OWSLib/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0m05225g1sqd2i8r2riaan33953hfni9wjq7n225snhl7klsb5gc";
> +  };
> +
> +  buildInputs = [ dateutil pep8 pillow pyproj pytz requests tox ];
> +  checkInputs = [ pytest pytestcov ];
> +
> +  doCheck = false;

No tests run and the build fails because no test run. I figured this was a bug in the python build infrastructure.
