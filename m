From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.publicsuffix: fix build
Date: Mon, 13 Jan 2020 13:26:46 +0000
Message-ID: <77613.rc365801774@nixpkgs.nixlore.dev>
In-Reply-To: <77613.patch.918c650f66bc@nixpkgs.nixlore.dev>
References: <77613@nixpkgs.nixlore.dev> <77613.patch.918c650f66bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77613#discussion_r365801774
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/publicsuffix/default.nix b/pkgs/development/python-modules/publicsuffix/default.nix
> @@ -10,11 +10,8 @@ buildPythonPackage rec {
> [...]
>  
>  
> -  # fix the ASCII-mode LICENSE file read
>    # disable test_fetch and the doctests (which also invoke fetch)
> -  patchPhase = stdenv.lib.optionalString isPy3k ''
> -    sed -i "s/)\.read(/,encoding='utf-8'\0/" setup.py
> -  '' + ''
> +  patchPhase = ''

postPatch please
