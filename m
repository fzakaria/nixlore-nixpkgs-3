From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 07:11:58 +0000
Message-ID: <84122.rc402778532@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402778532
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -89,24 +89,24 @@ rec {
> [...]
> +      if length list == 1 then head list
> +      else if all isFunction list then x: mergeDefaultOption loc (map (f: f x) list)
> +      else if all isList list then concatLists list
> +      else if all isAttrs list then foldl' lib.mergeAttrs { } list
> +      else if all isBool list then foldl' lib.or false list
> +      else if all isString list then lib.concatStrings list
> +      else if all isInt list && all (x: x == head list) list then head list
> +      else throw "Cannot merge definitions of `${showOption loc}' given in ${showFiles (getFiles defs)}.";

This shouldn't be indented
