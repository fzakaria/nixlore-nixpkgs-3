From: "midischwarz12" <midischwarz12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added EnableTextMode Dwarf Fortress for playing CLI
Date: Thu, 09 May 2019 00:03:13 +0000
Message-ID: <61058.rc282298814@nixpkgs.nixlore.dev>
In-Reply-To: <61058.patch.b7d6ccd8da81@nixpkgs.nixlore.dev>
References: <61058@nixpkgs.nixlore.dev> <61058.patch.b7d6ccd8da81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61058#discussion_r282298814
X-GitHub-Login: midischwarz12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/dwarf-fortress/wrapper/default.nix b/pkgs/games/dwarf-fortress/wrapper/default.nix
> @@ -58,6 +59,10 @@ let
>    '' + lib.optionalString enableTWBT ''
>      substituteInPlace $out/data/init/init.txt \
>        --replace '[PRINT_MODE:2D]' '[PRINT_MODE:TWBT]'
> +  '' + 
> + lib.optionalString enableTextMode ''

I feel like it would be more readable to merge these two lines (62 and 63). I would have it read something like:
`'' + lib.optionalString enableTextMode ''`.
