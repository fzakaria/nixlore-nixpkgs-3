From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tensorflow: 0.10.0 -> 0.12.0rc0
Date: Wed, 30 Nov 2016 08:48:34 +0000
Message-ID: <20794.rc90189692@nixpkgs.nixlore.dev>
In-Reply-To: <20794.patch.69c9298259c2@nixpkgs.nixlore.dev>
References: <20794@nixpkgs.nixlore.dev> <20794.patch.69c9298259c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20794#discussion_r90189692
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30460,28 +30463,46 @@ in {
> [...]
> +  # project's build system is an arcane beast based on bazel. Untangling
> +  # it and building the wheel from source is an open problem.
>  
> -  tensorflow = self.tensorflowNoGpuSupport;
> +  tensorflow = self.tensorflowWithoutGpu;
>  
> -  tensorflowNoGpuSupport = buildPythonPackage rec {
> +  tensorflowWithoutGpu = buildPythonPackage rec {

Is this with generic GPU support, or specifically Cuda? If I am correct it is Cuda only, and therefore the name should reflect that: `tensorflowWithoutCuda` and `tensorflowWithCuda`
