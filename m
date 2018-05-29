From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Tue, 29 May 2018 17:15:39 +0000
Message-ID: <33673.rc191504505@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.2b5a04edb61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r191504505
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter/default.nix b/pkgs/applications/editors/jupyter/default.nix
> @@ -0,0 +1,16 @@
> +{ python3
> +, jupyterKernels
> +, kernelDefinitions ? jupyterKernels.defaultKernelDefinition
> +}:
> +
> +let
> +
> +  jupyterPath = (jupyterKernels.create  { kernelDefinitions =  kernelDefinitions; });

inherit / space
