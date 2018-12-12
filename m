From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundlerEnv: improve handling of groups
Date: Wed, 12 Dec 2018 23:45:35 +0000
Message-ID: <51884.rc241227037@nixpkgs.nixlore.dev>
In-Reply-To: <51884.patch.67b1265fb3d3@nixpkgs.nixlore.dev>
References: <51884@nixpkgs.nixlore.dev> <51884.patch.67b1265fb3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51884#discussion_r241227037
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/default.nix b/lib/default.nix
> @@ -61,10 +61,10 @@ let
> [...]
>        importJSON warn info nixpkgsVersion version mod compare
>        splitByAndCompare functionArgs setFunctionArgs isFunction;
> -    inherit (fixedPoints) fix fix' extends composeExtensions
> +    inherit (fixedPoints) fix fix' converge extends composeExtensions
>        makeExtensible makeExtensibleWithCustomName;
>      inherit (attrsets) attrByPath hasAttrByPath setAttrByPath
> -      getAttrFromPath attrVals attrValues catAttrs filterAttrs
> +      getAttrFromPath attrVals attrValues getAttrs catAttrs filterAttrs

fwiw, not all new functions need to be exposed here.
