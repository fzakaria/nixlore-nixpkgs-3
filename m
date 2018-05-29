From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jupyter: init service
Date: Tue, 29 May 2018 17:12:12 +0000
Message-ID: <33673.rc191503384@nixpkgs.nixlore.dev>
In-Reply-To: <33673.rc172019687@nixpkgs.nixlore.dev>
References: <33673@nixpkgs.nixlore.dev> <33673.rc172019687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33673#discussion_r191503384
X-GitHub-Login: FRidh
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

Keep the default as minimal as possible.
