From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/9]_pytorch:_0.2.0_=E2=86=92_0.3.1_with_CUDA_and_cu?= =?utf-8?q?DNN?=
Date: Sat, 07 Apr 2018 18:49:59 +0000
Message-ID: <38530.rc179924919@nixpkgs.nixlore.dev>
In-Reply-To: <38530.patch.83592fd15adc@nixpkgs.nixlore.dev>
References: <38530@nixpkgs.nixlore.dev> <38530.patch.83592fd15adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38530#discussion_r179924919
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8469,7 +8469,17 @@ in {
> [...]
> +  };
> +
> +  pytorchWithCuda = self.pytorch.override {
> +    cudaSupport = true;
> +  };
> +
> +  pytorchWithoutCuda = self.pytorch.override {
> +    cudaSupport = false;

I tried to build the package on a system without cuda and found that setting cudaSupport = false is actualy not enough. This way cuda library dependency still is being built. It disappeared then I set cudatoolkit and cudnn to null explicitly.
