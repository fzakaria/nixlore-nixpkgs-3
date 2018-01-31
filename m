From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 31 Jan 2018 20:55:03 +0000
Message-ID: <33673.rc165183615@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.22ef965da38c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r165183615
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/jupyter/default.nix b/nixos/modules/services/development/jupyter/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +
> +let
> +
> +  cfg = config.services.jupyter;
> +
> +
> +  kernels = (pkgs.jupyterKernels.create  {
> +    kernelDefinitions = if cfg.kernels != null

I've basically had to move the null check here now.
I though of passing the `pkgs.jupyterKernels.defaultKernelConfig` as the default value for `jupyter.kernels`, but the it complains that it contains a reference to a derivation. (I can understand that having to build a derivation to create the doc is not the greatest).
