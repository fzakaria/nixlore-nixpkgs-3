From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 05:00:51 +0000
Message-ID: <84122.rc402737849@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402737849
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -197,8 +198,9 @@ rec {
>      default:
>      # Input list
>      list:
> -    let found = filter pred list;
> -    in if found == [] then default else head found;
> +    let
> +      found = filter pred list;
> +    in if found == [ ] then default else head found;

This get expanded because there is exists newline between `let` and `in`. However, body `in` doesn't get expanded. 

I think the rules should be more relaxed?
