From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 21:28:15 +0000
Message-ID: <83518.rc399546552@nixpkgs.nixlore.dev>
In-Reply-To: <83518.rc399471649@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.rc399471649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399546552
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6732,7 +6752,9 @@ in {
>      inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
>    };
>  
> -  tensorflow = self.tensorflow-build;
> +  tensorflow = self.tensorflow-1;
> +  tensorflow-1 = self.tensorflow-build-1;

I'd prefer to default to the more recent version. I think some slight inconvenience for people that are still stuck at 1 is acceptable, and I'd rather have the current version as the "blessed path".

If we decide to drop `tf1` at some point, that would also be easier if `tf2` was the default.
