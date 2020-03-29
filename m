From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:54:20 +0000
Message-ID: <83705.rc399837942@nixpkgs.nixlore.dev>
In-Reply-To: <83705.rc399836985@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev> <83705.rc399836985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#discussion_r399837942
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -124,6 +124,24 @@ let
>      paths = [ etcPkg ] ++ basePkgs ++ targetPaths;
>      extraOutputsToInstall = [ "out" "lib" "bin" ] ++ extraOutputsToInstall;
>      ignoreCollisions = true;
> +    postBuild = ''
> +      if [ -d  $out/share/gsettings-schemas/ ]; then
> +          # Create the standard schemas directory
> +          rm -rf $out/share/glib-2.0

Hmm, I didn't think of that. The problem was that `share/glib-2.0` was getting linked as a n empty directory. Maybe I can check if the directory isn't a symlink.
