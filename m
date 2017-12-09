From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytorch-0.3 with cuda and cudnn
Date: Sat, 09 Dec 2017 09:02:05 +0000
Message-ID: <32438.rc155916982@nixpkgs.nixlore.dev>
In-Reply-To: <32438.patch.83592fd15adc@nixpkgs.nixlore.dev>
References: <32438@nixpkgs.nixlore.dev> <32438.patch.83592fd15adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32438#discussion_r155916982
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8658,7 +8658,19 @@ in {
> [...]
> -  pytorch = callPackage ../development/python-modules/pytorch { };
> +  pytorch = callPackage ../development/python-modules/pytorch {
> +    cudaSupport = pkgs.config.cudaSupport or false;
> +    cudatoolkit = pkgs.cudatoolkit;
> +    cudnn = pkgs.cudnn;
> +  };
> +
> +  pytorchWithCuda = self.pytorch.override {

why add extra attributes when its a matter of overriding and setting `cudaSupport=true;`?
