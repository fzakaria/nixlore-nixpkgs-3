From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Small improvements to development GHC derivations
Date: Sun, 25 Dec 2016 11:52:32 +0000
Message-ID: <21393.rc93827875@nixpkgs.nixlore.dev>
In-Reply-To: <21393.patch.4541b1090491@nixpkgs.nixlore.dev>
References: <21393@nixpkgs.nixlore.dev> <21393.patch.4541b1090491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21393#discussion_r93827875
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -19,27 +19,26 @@ let
> [...]
>      url = "git://git.haskell.org/ghc.git";
>      inherit rev;
> -    sha256 = "1ryggmz961qd0fl50rkjjvi6g9azwla2vx9310a9nzjaj5x6ib4y";
> +    sha256 = "0rk6xy7kgxx849nprq1ji459p88nyy93236g841m5p6mdh7mmrcr";
>    };
>  
> -  postPatch = ''
> +  patchPhase = "patchShebangs .";

Please don't overwrite the default `patchPhase`. This change means that other people might add a `patches` attribute without realizing that none of the patches listed there will be applied.
