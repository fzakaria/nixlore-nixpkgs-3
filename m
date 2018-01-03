From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 13:38:46 +0000
Message-ID: <33367.rc159426316@nixpkgs.nixlore.dev>
In-Reply-To: <33367.rc159423762@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev> <33367.rc159423762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#discussion_r159426316
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1007,6 +1007,8 @@ in {
>  
>    backports_functools_lru_cache = callPackage ../development/python-modules/backports_functools_lru_cache { };
>  
> +  backports_functools_lru_cache_121 = callPackage ../development/python-modules/backports_functools_lru_cache_121 { };

Additional versions of packages are not permitted in `python-packages.nix` *at all* as they cause collisions, so also not inside expressions. Applications that are defined *outside* `python-packages.nix` can override the package set to insert whatever version they need.
