From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 19:50:42 +0000
Message-ID: <83518.rc399504254@nixpkgs.nixlore.dev>
In-Reply-To: <83518.rc399466110@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.rc399466110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399504254
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6708,12 +6708,20 @@ in {
>  
>    zerobin = callPackage ../development/python-modules/zerobin { };
>  
> -  tensorflow-estimator = callPackage ../development/python-modules/tensorflow-estimator { };
> +  tensorflow-estimator = self.tensorflow-estimator-1;

@matthewbauer Ah yes, but this is `python-packages`, where I think `self` has it's normal, fine meaning. What makes `all-packages.nix` so insidious is not only is the thing called `self` bad, it is different than the thing normally called `self`.
