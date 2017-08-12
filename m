From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Sat, 12 Aug 2017 16:24:12 +0000
Message-ID: <28174.rc132821409@nixpkgs.nixlore.dev>
In-Reply-To: <28174.patch.d332d768b53f@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev> <28174.patch.d332d768b53f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174#discussion_r132821409
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11763,7 +11763,7 @@ with pkgs;
>  
>    darwin = let
>      apple-source-releases = callPackage ../os-specific/darwin/apple-source-releases { };
> -  in apple-source-releases // rec {
> +  in recurseIntoAttrs (apple-source-releases // rec {

Not sure if we want to build everything in here, there's some stuff in there that depends on xcode and I don't know if all of the licences are correct.
