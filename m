From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 16:50:07 +0000
Message-ID: <51566.rc239528722@nixpkgs.nixlore.dev>
In-Reply-To: <51566.rc239503544@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev> <51566.rc239503544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#discussion_r239528722
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -193,7 +202,8 @@ let
>        };
>  
>        makeHomeDir = mkOption {
> -        default = false;
> +        # this needs to be enabled if GoogleOSLogin is enabled
> +        default = config.security.pam.enableGoogleOSLogin;

Honestly I'm not sure. I had the same thought as you but dismissed it as I'd think it was more surprising if things didn't work the same across services.
