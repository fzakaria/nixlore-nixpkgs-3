From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkg-config, pkgconf: Misc fixes
Date: Thu, 21 May 2020 14:54:23 +0000
Message-ID: <88518.rc428704013@nixpkgs.nixlore.dev>
In-Reply-To: <88518.patch.7e9d807f2cfb@nixpkgs.nixlore.dev>
References: <88518@nixpkgs.nixlore.dev> <88518.patch.7e9d807f2cfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88518#discussion_r428704013
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
> @@ -87,13 +96,15 @@ stdenv.mkDerivation {
> [...]
>      ''
>  
> -    + optionalString propagateDoc ''
> +    + optionalString propagateDoc (''
>        ##
> -      ## Man page and info support
> +      ## Man page and doc support
>        ##

Put the comment outside the builder so it doesn't cause a rebuild in the future, perhaps?
