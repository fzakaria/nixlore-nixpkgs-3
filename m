From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildFHSChrootEnv: link gsettings-schemas to FHS location
Date: Wed, 17 Jun 2020 20:15:13 +0000
Message-ID: <83705.rc441807148@nixpkgs.nixlore.dev>
In-Reply-To: <83705.rc429637824@nixpkgs.nixlore.dev>
References: <83705@nixpkgs.nixlore.dev> <83705.rc429637824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83705#discussion_r441807148
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
> @@ -124,6 +124,25 @@ let
>      paths = [ etcPkg ] ++ basePkgs ++ targetPaths;
>      extraOutputsToInstall = [ "out" "lib" "bin" ] ++ extraOutputsToInstall;
>      ignoreCollisions = true;
> +    postBuild = ''
> +      if [[ -d  $out/share/gsettings-schemas/ ]]; then
> +          # Create the standard schemas directory if needed
> +          if [[ -L $out/share/glib-2.0 ]]; then
> +              rm -rf $out/share/glib-2.0

@jtojnar I don't see anything relevant [here](
https://github.com/NixOS/nixpkgs/tree/b4e428ecd0535b73c42cd15ffc6028fd00a7c5ba/pkgs/servers/x11/xorg/default.nix#L1212)
