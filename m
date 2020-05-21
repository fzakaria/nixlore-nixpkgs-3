From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkg-config, pkgconf: Misc fixes
Date: Thu, 21 May 2020 15:16:34 +0000
Message-ID: <88518.rc428720307@nixpkgs.nixlore.dev>
In-Reply-To: <88518.rc428704013@nixpkgs.nixlore.dev>
References: <88518@nixpkgs.nixlore.dev> <88518.rc428704013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88518#discussion_r428720307
X-GitHub-Login: Ericson2314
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

Indeed! And at some point somebody should do the same for `cc-wrapper` and `bintools-wrapper`---I put the `##` in those before I learned to regret it.
