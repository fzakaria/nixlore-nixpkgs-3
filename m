From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Wed, 01 Apr 2020 01:48:16 +0000
Message-ID: <61253.rc401310715@nixpkgs.nixlore.dev>
In-Reply-To: <61253.patch.2672fb315ff1@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.patch.2672fb315ff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r401310715
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/deeplabcut/default.nix b/pkgs/applications/science/machine-learning/deeplabcut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  opencv3Ffmpeg = opencv3.override {enableFfmpeg = true;};
> +        
> +  pythonOverrides = python-self: python-super: {
> +    # openblas does not work https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-606893058
> +    numpy = python-super.numpy.override { blas = mkl; };
> +    # imgaug test stalls...
> +    imgaug = python-super.imgaug.overrideAttrs (old:{
> +      doInstallCheck = false;

Should this be pushed up to the package definition?
