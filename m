From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Wed, 08 Apr 2020 01:24:01 +0000
Message-ID: <84122.rc405205395@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r405205395
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/find-tarballs.nix b/maintainers/scripts/find-tarballs.nix
> @@ -18,17 +16,16 @@ let
>  
>    fetchurlDependencies =
>      filter
> -      (drv: drv.outputHash or "" != "" && drv.outputHashMode or "flat" == "flat"
> -          && drv.postFetch or "" == "" && (drv ? url || drv ? urls))
> -      dependencies;
> +      (drv: drv.outputHash or "" != "" && drv.outputHashMode or "flat" == "flat" && drv.postFetch or "" == "" && (drv ? url || drv ? urls))
> +    dependencies;

~function argument `dependencies` should be indented.~

turns function argument should align with its function.
