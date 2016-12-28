From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flatten nested kdeWrappers
Date: Wed, 28 Dec 2016 14:58:25 +0000
Message-ID: <21466.rc94041124@nixpkgs.nixlore.dev>
In-Reply-To: <21466.rc94039691@nixpkgs.nixlore.dev>
References: <21466@nixpkgs.nixlore.dev> <21466.rc94039691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21466#discussion_r94041124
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

actually, I meant that the items on https://github.com/abbradar/nixpkgs/blob/3b8fde2b3913fef8a4dffd2eead4121348fcc961/nixos/modules/services/x11/desktop-managers/kde5.nix#L87 would be included, minimizing the amount of symbolic links. Now I don't know whether it really makes a difference since this seems to be Plasma.
