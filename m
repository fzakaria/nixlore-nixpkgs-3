From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hdbscan: init at 0.8.12
Date: Thu, 26 Apr 2018 06:56:33 +0000
Message-ID: <37762.rc184286634@nixpkgs.nixlore.dev>
In-Reply-To: <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
References: <37762@nixpkgs.nixlore.dev> <37762.patch.f716e4a7d032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37762#discussion_r184286634
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hdbscan/default.nix b/pkgs/development/python-modules/hdbscan/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0yxi34frg2jwyvjl942qy4gq5pbx8dq4pf4p28d1xah8njchfqir";
> +  };
> +
> +  checkInputs = [ nose ];
> +
> +  installCheck = ''

This should be `checkPhase` (which is actually `installCheckPhase` for python packages).
