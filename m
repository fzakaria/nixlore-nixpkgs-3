From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Fri, 18 Aug 2017 02:19:22 +0000
Message-ID: <28174.rc133868645@nixpkgs.nixlore.dev>
In-Reply-To: <28174.rc132821409@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev> <28174.rc132821409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174#discussion_r133868645
X-GitHub-Login: matthewbauer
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

Well that's how it's always been actually. This PR didn't change any of that- just what is listed by Hydra changes.
