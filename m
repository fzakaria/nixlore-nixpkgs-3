From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.python-forecastio: init at 1.4.0
Date: Mon, 25 Jun 2018 13:48:26 +0000
Message-ID: <42052.rc197802165@nixpkgs.nixlore.dev>
In-Reply-To: <42052.patch.ecac42bd87eb@nixpkgs.nixlore.dev>
References: <42052@nixpkgs.nixlore.dev> <42052.patch.ecac42bd87eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42052#discussion_r197802165
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-forecastio/default.nix b/pkgs/development/python-modules/python-forecastio/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0m6lf4a46pnwm5xg9dnmwslwzrpnj6d9agw570grciivbvb1ji0l";
> +
> +  };
> +
> +  checkInputs = [ nose coverage responses ];

no need for `responses` here as it's in `propagatedBuildInputs`
