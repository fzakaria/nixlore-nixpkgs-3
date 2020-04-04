From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-desktop: wrap with wrapGAppsHook
Date: Sat, 04 Apr 2020 22:32:46 +0000
Message-ID: <84285.rc403547706@nixpkgs.nixlore.dev>
In-Reply-To: <84285.patch.fe6addbbf717@nixpkgs.nixlore.dev>
References: <84285@nixpkgs.nixlore.dev> <84285.patch.fe6addbbf717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84285#discussion_r403547706
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix b/pkgs/applications/networking/instant-messengers/riot/riot-desktop.nix
> @@ -27,7 +24,14 @@ in mkYarnPackage rec {
>    packageJSON = ./riot-desktop-package.json;
>    yarnNix = ./riot-desktop-yarndeps.nix;
>  
> -  nativeBuildInputs = [ makeWrapper gtk3 ];
> +  nativeBuildInputs = [ wrapGAppsHook ];
> +
> +  extraBuildInputs = [

Oh, right: gtk3 is not a native dependency. I don't know what `extraBuildInputs` is exactly, though.
