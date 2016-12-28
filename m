From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flatten nested kdeWrappers
Date: Wed, 28 Dec 2016 14:53:28 +0000
Message-ID: <21466.rc94040572@nixpkgs.nixlore.dev>
In-Reply-To: <21466.rc94039691@nixpkgs.nixlore.dev>
References: <21466@nixpkgs.nixlore.dev> <21466.rc94039691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466#discussion_r94040572
X-GitHub-Login: abbradar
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

You mean so that it can't be `mkForce`d? Good idea!
