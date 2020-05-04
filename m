From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 04 May 2020 07:12:08 +0000
Message-ID: <50679.rc419247122@nixpkgs.nixlore.dev>
In-Reply-To: <50679.rc238369071@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev> <50679.rc238369071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#discussion_r419247122
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/weights/keras/resnet50.nix b/pkgs/applications/science/machine-learning/weights/keras/resnet50.nix
> @@ -0,0 +1,12 @@
> [...]
> +  inherit stdenvNoCC fetchurl;
> +  model = "resnet50";
> +  version = "2018-08-06";
> +  weights =
> +    if top
> +    then "resnet50_weights_tf_dim_ordering_tf_kernels.h5"
> +    else "resnet50_weights_tf_dim_ordering_tf_kernels_notop.h5";
> +  sha256 = "017m98glf5jm9qwsb64mki6s28by2qm3s3pkqidw3z7kmwyv9j36";

I'm thinking separate derivations then. But if I were to do this, how would `src = ... ` work? I keep forgetting how multiple srcs work for derivations.
