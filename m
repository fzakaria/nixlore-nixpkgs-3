From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:48:42 +0000
Message-ID: <84122.rc402734938@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402734938
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -75,15 +76,17 @@ rec {
> [...]
> -        then k: v: map (mkLine k) (if lib.isList v then v else [v])
> -        else k: v: [ (mkLine k v) ];
> -  in attrs: libStr.concatStrings (lib.concatLists (libAttr.mapAttrsToList mkLines attrs));
> +  toKeyValue =
> +    { mkKeyValue ? mkKeyValueDefault { } "="
> +    , listsAsDuplicateKeys ? false
> +    }:
> +      let

function body should stay on the same level
