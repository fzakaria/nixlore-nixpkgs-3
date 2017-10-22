From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib/types: add signed/unsigned integer types
Date: Sun, 22 Oct 2017 11:22:29 +0000
Message-ID: <27965.rc146128640@nixpkgs.nixlore.dev>
In-Reply-To: <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
References: <27965@nixpkgs.nixlore.dev> <27965.patch.467f6cb4705e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27965#discussion_r146128640
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -107,22 +107,83 @@ rec {
> [...]
> +        betweenDesc = lowest: highest:
> +          "${toString lowest} and ${toString highest} (both inclusive)";
> +        between = lowest: highest: assert lowest <= highest;
> +          addCheck int (x: x >= lowest && x <= highest) // {
> +            name = "intBetween";
> +            description = "Integer between ${betweenDesc lowest highest}.";
> +          };
> +        ign = lowest: highest: name: docStart:

what does ign mean?
