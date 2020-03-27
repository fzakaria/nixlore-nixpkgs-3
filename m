From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:35:56 +0000
Message-ID: <83518.rc399466110@nixpkgs.nixlore.dev>
In-Reply-To: <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399466110
X-GitHub-Login: matthewbauer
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

I'm pretty sure self is deprecated (by you in fact!):

https://github.com/NixOS/nixpkgs/blob/728188794e6ce021948697c967318934907d67fa/pkgs/top-level/all-packages.nix#L14-L21
