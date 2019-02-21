From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: fix build compiling with ghc 8.4.4
Date: Thu, 21 Feb 2019 07:36:55 +0000
Message-ID: <53748.rc258807794@nixpkgs.nixlore.dev>
In-Reply-To: <53748.patch.4bd060e333e6@nixpkgs.nixlore.dev>
References: <53748@nixpkgs.nixlore.dev> <53748.patch.4bd060e333e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53748#discussion_r258807794
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -3,6 +3,18 @@
>  }:
> 
>  let
> +  # sphinx update to 1.8.x broke ghc versions < 8.6
> +  sphinx_1_7_9 = buildPackages.python3Packages.sphinx.overridePythonAttrs (o:

Please add the old Sphinx version into `python-packages.nix`.
