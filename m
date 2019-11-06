From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 06 Nov 2019 21:03:47 +0000
Message-ID: <61253.rc343326172@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.5a5d24b2bd87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r343326172
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deeplabcut/default.nix b/pkgs/development/python-modules/deeplabcut/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  /* checkInputs = with python3Packages; [ */
> +      /* py */
> +  /* ]; */
> +  doCheck = false;
> +
> +
> +  postInstall = ''
> +    cp $resnet101/* $out/lib/${python.libPrefix}/site-packages/deeplabcut/pose_estimation_tensorflow/models/pretrained/

what about resnet50?
