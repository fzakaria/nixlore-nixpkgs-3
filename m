From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fcmaes: init at 0.9.5.7
Date: Mon, 30 Mar 2020 17:43:17 +0000
Message-ID: <83787.rc400376426@nixpkgs.nixlore.dev>
In-Reply-To: <83787.rc400349229@nixpkgs.nixlore.dev>
References: <83787@nixpkgs.nixlore.dev> <83787.rc400349229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83787#discussion_r400376426
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fcmaes/default.nix b/pkgs/development/python-modules/fcmaes/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cd _fcmaescpp
> +    sh install.sh
> +    cd ..
> +  '';
> +
> +  propagatedBuildInputs = [
> +    armadillo
> +    mkl

It's a runtime dependency: `mkl_rt` is loaded when we import `fcmaescpp` in python.
