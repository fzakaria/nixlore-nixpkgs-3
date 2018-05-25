From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 08:47:11 +0000
Message-ID: <41009.rc190828986@nixpkgs.nixlore.dev>
In-Reply-To: <41009.rc190497714@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev> <41009.rc190497714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#discussion_r190828986
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cask/default.nix b/pkgs/development/tools/build-managers/cask/default.nix
> @@ -1,10 +1,10 @@
> [...]
> +{ emacsPackagesNg, writeScriptBin, lib }:
>  let
>  
>    emacs = emacsPackagesNg.emacsWithPackages (epkgs: [ epkgs.cask-package-toolset ]);
>    cpt = emacsPackagesNg.cask-package-toolset;
>  
> -in writeScriptBin "cask" ''
> +in writeScriptBin "cask-${lib.getVersion emacs}" ''

Ok good catch! I'll just leave that out then.
