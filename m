From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-id: 3.2.0 -> 3.3.0
Date: Wed, 23 Dec 2026 13:41:41 +0000
Message-ID: <606309.rc5033334532@nixpkgs.nixlore.dev>
In-Reply-To: <606309.patch.532fd6939eaa@nixpkgs.nixlore.dev>
References: <606309@nixpkgs.nixlore.dev> <606309.patch.532fd6939eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606309#discussion_r5033334532
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
> @@ -37,6 +40,10 @@ buildGoModule (finalAttrs: {
>      cp -r ${finalAttrs.frontend}/lib/pocket-id-frontend/dist frontend/dist
>    '';
>  
> +  preCheck = ''
> +    unset subPackages
> +  '';

Why is this needed? Check passes with `subPackages` set.
