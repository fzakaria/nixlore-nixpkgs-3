From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Wed, 03 Jan 2018 05:54:24 +0000
Message-ID: <33312.rc159364311@nixpkgs.nixlore.dev>
In-Reply-To: <33312.rc159364151@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.rc159364151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r159364311
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,14 +26,32 @@ rec {
> [...]
> +      filter = filter';
> +      outPath = builtins.filterSource filter' origSrc;
> +      _isLibCleanSourceWith = true;
> +    };
>  
>    # Filter sources by a list of regular expressions.
>    #
>    # E.g. `src = sourceByRegex ./my-subproject [".*\.py$" "^database.sql$"]`

I realize this is tangential to your actual change. Feel free to ignore while I look into opening a separate PR.
