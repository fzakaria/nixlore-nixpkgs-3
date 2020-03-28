From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Sat, 28 Mar 2020 02:30:45 +0000
Message-ID: <83518.rc399608190@nixpkgs.nixlore.dev>
In-Reply-To: <83518.rc399471649@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.rc399471649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399608190
X-GitHub-Login: Ericson2314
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

@timokau I'd to merge this branch to both 20.03 and master, in which case it should be non-breaking, so I'll make a PR for switching the default after.
