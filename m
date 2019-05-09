From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Thu, 09 May 2019 11:13:58 +0000
Message-ID: <61142.rc282441401@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#discussion_r282441401
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/default.nix b/pkgs/applications/version-management/git-and-tools/default.nix
> @@ -75,11 +75,15 @@ let
> [...]
> +    pythonPackages = python2Packages;
> +  };
>  
>    git-codeowners = callPackage ./git-codeowners { };
>  
> -  git-cola = callPackage ./git-cola { };
> +  git-cola = callPackage ./git-cola {
> +    pythonPackages = python2Packages;

Rather than adding an override in `all-packages.nix` it's better to change the name of the function argument to `python2Packages` so no override is necessary at all.
