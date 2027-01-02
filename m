From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: fix bash completion
Date: Sat, 02 Jan 2027 12:29:25 +0000
Message-ID: <610108.rc5122367188@nixpkgs.nixlore.dev>
In-Reply-To: <610108.patch.c585c52b5e6a@nixpkgs.nixlore.dev>
References: <610108@nixpkgs.nixlore.dev> <610108.patch.c585c52b5e6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610108#discussion_r5122367188
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102122925.U-MehbUUh_rJATbAuxm0MSDefLUN4Jfkg1tfMPOXMnI@z>

> diff --git a/pkgs/build-support/php/pkgs/composer-phar.nix b/pkgs/build-support/php/pkgs/composer-phar.nix
> @@ -52,8 +52,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    '';
>  
>    postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    # The completion is registered for composer.phar instead of composer

I believe we should not add comment in the script, let's move them out of it.
