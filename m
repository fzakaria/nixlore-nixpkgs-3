From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Integration of kernels and extensions with jupyter
Date: Tue, 06 Nov 2018 16:47:46 +0000
Message-ID: <49807.rc231202433@nixpkgs.nixlore.dev>
In-Reply-To: <49807.rc231199765@nixpkgs.nixlore.dev>
References: <49807@nixpkgs.nixlore.dev> <49807.rc231199765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49807#discussion_r231202433
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gnuplot-kernel/default.nix b/pkgs/development/python-modules/gnuplot-kernel/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "32ea9e8e52c8fd5f4c0611886cccc211f5c4038abfe89867f1ef4d6e2318268d";
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ notebook metakernel gnuplot ];

Yes we should. Currently I am trying to get the `gnuplot_kernel` to work. It freezes on me for an unknown reason.
