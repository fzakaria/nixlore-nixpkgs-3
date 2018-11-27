From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mnist: init at 2018-11-16
Date: Tue, 27 Nov 2018 13:45:51 +0000
Message-ID: <50448.rc236668599@nixpkgs.nixlore.dev>
In-Reply-To: <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
References: <50448@nixpkgs.nixlore.dev> <50448.patch.9572ebe3b8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50448#discussion_r236668599
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/machine-learning/mnist/default.nix b/pkgs/data/machine-learning/mnist/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      sha256 = "0p152200wwx0w65sqb65grb3v8ncjp230aykmvbbx2sm19556lim";
> +    };
> +    test-images= fetchurl {
> +      url = "http://yann.lecun.com/exdb/mnist/t10k-images-idx3-ubyte.gz";
> +      sha256 = "1rn4vfigaxn2ms24bf4jwzzflgp3hvz0gksvb8j7j70w19xjqhld";
> +    };
> +    test-labels= fetchurl {
> +      url = "http://yann.lecun.com/exdb/mnist/t10k-labels-idx1-ubyte.gz";

Those URL can be considered stable, right? I mean, those datasets are frozen now and won't change anytime soon.
