From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus: expose CLI executables + increase device support
Date: Tue, 24 Mar 2020 10:13:49 +0000
Message-ID: <83234.rc397039123@nixpkgs.nixlore.dev>
In-Reply-To: <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
References: <83234@nixpkgs.nixlore.dev> <83234.patch.088b7d4a7ab6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83234#discussion_r397039123
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
> @@ -78,8 +106,8 @@ let
>    };
>  
>  # I think modelsim_ase/linux/vlm checksums itself, so use FHSUserEnv instead of `patchelf`
> -in buildFHSUserEnv {
> -  name = "quartus-prime-lite";
> +in buildFHSUserEnv rec {
> +  name = "quartus-wrapper";

Maybe the directory where this nix file resides should change along this change? My opinion is not strong, but I tend to think it's not that important and it will introduce un-updated user installed derivations - because `nix-env` uses the `name` attribute to check for updates, not the attribute path (sigh).
