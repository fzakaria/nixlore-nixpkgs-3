From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Thu, 17 Aug 2017 21:22:26 +0000
Message-ID: <28174.rc133832649@nixpkgs.nixlore.dev>
In-Reply-To: <28174.rc132821409@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev> <28174.rc132821409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174#discussion_r133832649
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

apparently not, but something like this looks ok.

```nix
      darwin = packagePlatforms pkgs.darwin // {
        cf-private = {};
        osx_private_sdk = {};
        xcode = {};
      };

```
