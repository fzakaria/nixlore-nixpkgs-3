From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add checkPhase to pythonPackages.astropy and several other related packages
Date: Wed, 24 Jul 2019 19:31:08 +0000
Message-ID: <65295.rc306984178@nixpkgs.nixlore.dev>
In-Reply-To: <65295.rc306530868@nixpkgs.nixlore.dev>
References: <65295@nixpkgs.nixlore.dev> <65295.rc306530868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65295#discussion_r306984178
X-GitHub-Login: smaret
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

Thanks, done.
