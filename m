From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 03:05:19 +0000
Message-ID: <84122.rc405231862@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405231862
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -365,82 +361,88 @@ rec {
> [...]
> -      # minGW. So it's easier to make gnu* the default for the MinGW, but
> -      # hack-in MSVC for the non-MinGW case right here.
> +      then { cpu = elemAt l 0; kernel = "windows"; abi = "cygnus"; }
> +        # MSVC ought to be the default ABI so this case isn't needed. But then it
> +        # becomes difficult to handle the gnu* variants for Aarch32 correctly for
> +        # minGW. So it's easier to make gnu* the default for the MinGW, but
> +        # hack-in MSVC for the non-MinGW case right here.
>        else if elemAt l 1 == "windows"

Comment should aligned with the `if ... then ... else` token
