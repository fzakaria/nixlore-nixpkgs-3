From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Wed, 27 Feb 2019 16:39:17 +0000
Message-ID: <53599.rc260837012@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc260729948@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc260729948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r260837012
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +, virtualenv
> +, functools32
> +, pytest
> +}:
> +
> +let
> +  cleo6 = cleo.overrideAttrs (oldAttrs: rec {
> +    version = "0.6.8";

> We usually can't have a Python package depend on a version that's not the default because this can lead to conflicts. Was there a reason we allowed this back then?
And isn't poetry only ever used as an application, i.e. never imported?

Yeah it is weird that I forgot about that, especially since we're always mentioning this :smile: 
I can move this out of `python-modules`.
