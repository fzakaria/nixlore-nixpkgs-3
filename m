From: "schneefux" <schneefux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Sat, 03 Mar 2018 15:20:42 +0000
Message-ID: <33673.rc172019687@nixpkgs.nixlore.dev>
In-Reply-To: <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.patch.cec28b1b7b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r172019687
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/jupyterKernels/default.nix b/pkgs/development/misc/jupyterKernels/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +let
> +
> +  defaultKernelDefinition = {
> +    python3 = let
> +      env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
> +              ipykernel
> +              pandas
> +              scikitlearn

Are these Jupyter dependencies or just nice to have packages?
