From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] enable hydra jobs for packages x86_64-linux does not support
Date: Sun, 13 Aug 2017 05:33:05 +0000
Message-ID: <28174.rc132832734@nixpkgs.nixlore.dev>
In-Reply-To: <28174.rc132821409@nixpkgs.nixlore.dev>
References: <28174@nixpkgs.nixlore.dev> <28174.rc132821409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28174#discussion_r132832734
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

apple-source-releases should be okay to build, right? Maybe we can just use that?

Questionable ones might be:
- usr-include
- osx_private_sdk
- xcode
- cf-private

(they are probably already being built just not listed on hydra because they are dependencies of different things)
