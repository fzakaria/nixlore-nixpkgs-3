From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix Numpy on PyPy
Date: Thu, 10 Jan 2019 19:35:15 +0000
Message-ID: <53771.rc246893757@nixpkgs.nixlore.dev>
In-Reply-To: <53771.rc246893157@nixpkgs.nixlore.dev>
References: <53771@nixpkgs.nixlore.dev> <53771.rc246893157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53771#discussion_r246893757
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest/default.nix b/pkgs/development/python-modules/pytest/default.nix
> @@ -23,7 +23,10 @@ let generic = { version, sha256 }:
>        ++ stdenv.lib.optionals (!isPy3k) [ funcsigs ]
>        ++ stdenv.lib.optionals (pythonOlder "3.6") [ pathlib2 ];
>  
> -    checkPhase = ''
> +    checkPhase = if isPyPy then ''

I wasn't sure if the hooks were necessary.
