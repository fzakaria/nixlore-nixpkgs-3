From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add checkPhase to pythonPackages.astropy and several other related packages
Date: Tue, 23 Jul 2019 21:00:41 +0000
Message-ID: <65295.rc306530868@nixpkgs.nixlore.dev>
In-Reply-To: <65295.patch.d75e148c7e24@nixpkgs.nixlore.dev>
References: <65295@nixpkgs.nixlore.dev> <65295.patch.d75e148c7e24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65295#discussion_r306530868
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyregion/default.nix b/pkgs/development/python-modules/pyregion/default.nix
> @@ -25,6 +27,29 @@ buildPythonPackage rec {
>      astropy
>    ];
>  
> +  # Upstream patch needed for the test to pass
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/astropy/pyregion/pull/136.patch";

It's nice to use the `name` attribute to give the patch a brief description. e.g. in this case maybe `conftest-astropy-3-fix.patch`.
