From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 13:24:38 +0000
Message-ID: <33367.rc159423762@nixpkgs.nixlore.dev>
In-Reply-To: <33367.r86366833@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev> <33367.r86366833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#discussion_r159423762
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1007,6 +1007,8 @@ in {
>  
>    backports_functools_lru_cache = callPackage ../development/python-modules/backports_functools_lru_cache { };
>  
> +  backports_functools_lru_cache_121 = callPackage ../development/python-modules/backports_functools_lru_cache_121 { };

Even if `arrow` really does require a very specific version of `lru_cache` this version should not be exposed in `python-packages.nix`.

Ideally `arrow` should be patched to not require a very explicit version but if it really does this override should be moved to the `arrow` directory.
