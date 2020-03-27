From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:40:04 +0000
Message-ID: <83518.rc399468306@nixpkgs.nixlore.dev>
In-Reply-To: <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev> <83518.patch.a730888ce0c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#discussion_r399468306
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/2/default.nix b/pkgs/development/python-modules/tensorflow/2/default.nix
> @@ -0,0 +1,427 @@
> [...]
> +      cudatoolkit.out
> +      # for some reason some of the required libs are in the targets/x86_64-linux
> +      # directory; not sure why but this works around it
> +      "${cudatoolkit}/targets/${stdenv.system}"
> +    ];
> +  };
> +
> +  cudatoolkit_cc_joined = symlinkJoin {

for this as well
