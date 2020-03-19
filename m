From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] demo of nixpkgs-fmt 35ae8e6498e23d1b05091976acc0ae2a6f749096
Date: Thu, 19 Mar 2020 10:43:45 +0000
Message-ID: <82932.rc394935091@nixpkgs.nixlore.dev>
In-Reply-To: <82932@nixpkgs.nixlore.dev>
References: <82932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82932#discussion_r394935091
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -144,90 +164,125 @@ rec {
> [...]
> +          then ''"${libStr.escape [ ''"'' ] v}"''
> +          else
> +            if true == v
> +            then "true"
> +            else
> +              if false == v
> +              then "false"
> +              else

This is where «else if» seems worth the complexity.
