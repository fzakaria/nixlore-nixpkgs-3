From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Refactoring nixpkgs using nixpkgs-fmt
Date: Fri, 03 Apr 2020 04:28:51 +0000
Message-ID: <84122.rc402730404@nixpkgs.nixlore.dev>
In-Reply-To: <84122@nixpkgs.nixlore.dev>
References: <84122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84122#discussion_r402730404
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -32,18 +32,22 @@ rec {
> [...]
>        //
> -      (if (drv ? crossDrv && drv ? nativeDrv)
> -       then {
> -         crossDrv = overrideDerivation drv.crossDrv f;
> -         nativeDrv = overrideDerivation drv.nativeDrv f;
> -       }
> -       else { }));
> +      (

~This shouldn't be expanded~

This got expanded because of `if then else`. This behavior is correct.
