From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Sun, 29 Mar 2020 18:46:17 +0000
Message-ID: <83705.rc399836985@nixpkgs.nixlore.dev>
In-Reply-To: <83705.patch.f5ff64c2e0f4@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev> <83705.patch.f5ff64c2e0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#discussion_r399836985
X-GitHub-Login: jtojnar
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

Not sure how `buildFHSChrootEnv` works, will this not remove schemas from unfree deb packages symlinked to the environment?
