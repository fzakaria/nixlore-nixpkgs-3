From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:46:20 +0000
Message-ID: <83518.rc399471649@nixpkgs.nixlore.dev>
In-Reply-To: <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399471649
X-GitHub-Login: FRidh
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

We use underscores for version numbers in attribute names.
```
tensorflow = self.tensorflow_1;  # 2, I don't know
tensorflow_1 = ...;
tensorflow_2 = ...;
```
