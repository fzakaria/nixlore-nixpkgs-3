From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.15.7 -> 0.16.4
Date: Sat, 15 Feb 2020 05:40:11 +0000
Message-ID: <80163.rc379746795@nixpkgs.nixlore.dev>
In-Reply-To: <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
References: <80163@nixpkgs.nixlore.dev> <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80163#discussion_r379746795
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
> @@ -22,7 +22,7 @@ let
>      res=$(${curl}/bin/curl \
>        --silent \
>        "https://api.github.com/repos/${urlEscape owner}/$(${urlEscapeSh} "$repo")/releases/latest")
> -    if [[ "$(printf "%s" "$res" | ${jq}bin/jq '.message')" =~ "rate limit" ]]; then
> +    if [[ "$(printf "%s" "$res" | ${jq}/bin/jq '.message')" =~ "rate limit" ]]; then

This never worked previously, but its failure just prints a warning :)
