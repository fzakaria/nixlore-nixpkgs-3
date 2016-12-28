From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flatten nested kdeWrappers
Date: Wed, 28 Dec 2016 14:45:01 +0000
Message-ID: <21466.rc94039691@nixpkgs.nixlore.dev>
In-Reply-To: <21466.patch.1dceb2290cb9@nixpkgs.nixlore.dev>
References: <21466@nixpkgs.nixlore.dev> <21466.patch.1dceb2290cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466#discussion_r94039691
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/kde5.nix b/nixos/modules/services/x11/desktop-managers/kde5.nix
> @@ -31,204 +31,224 @@ in
> [...]
>  
>    };
>  
>  
> -  config = mkIf (xcfg.enable && cfg.enable) {
> +  config = mkMerge [
> +    (mkIf (cfg.extraPackages != []) {
> +      environment.systemPackages = [ (kde5.kdeWrapper cfg.extraPackages) ];

I think `kdeWrapper` should be applied to `extraPackages ++ systemPackages` with the latter being the long list of KDE dependencies.
