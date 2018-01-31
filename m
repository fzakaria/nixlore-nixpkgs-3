From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Wed, 31 Jan 2018 20:52:36 +0000
Message-ID: <33673.rc165182990@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r165182990
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/jupyterKernels/default.nix b/pkgs/development/misc/jupyterKernels/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      logo64 = "${env.sitePackages}/ipykernel/resources/logo-64x64.png";
> +    };
> +  };
> +
> +in
> +{
> +  defaultKernelDefinition = defaultKernelDefinition;
> +  create = { kernelDefinitions ?  defaultKernelDefinition }:

@FRidh I'm not certain this is better.
Now I'm exporting a set instead of exporting a function so I can re-use the default value in all the packages that might use it.
