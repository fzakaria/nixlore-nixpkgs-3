From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 09:46:25 +0000
Message-ID: <26805.rc123874480@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#discussion_r123874480
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -80,11 +80,11 @@ stdenv.mkDerivation rec {
> [...]
>    # Makefile:3440: *** Recursive variable 'INSTALL' references itself (eventually).  Stop.
> -  ${if hostPlatform == buildPlatform then null else "preInstall"} = ''
> +  preInstall = optionalString (hostPlatform == buildPlatform) ''
>      sed -i Makefile -e 's|^INSTALL =.*|INSTALL = ${buildPackages.coreutils}/bin/install -c|'
>    '';
>  
> -  ${if hostPlatform == buildPlatform then null else "postInstall"} = ''
> +  postInstall = optionalString (hostPlatform == buildPlatform) ''

Same inverted logic?
