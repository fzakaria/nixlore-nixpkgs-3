From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/icons: match XCURSOR_PATH spec
Date: Wed, 18 Sep 2019 16:41:44 +0000
Message-ID: <69031.rc325780101@nixpkgs.nixlore.dev>
In-Reply-To: <69031.rc325763781@nixpkgs.nixlore.dev>
References: <69031@nixpkgs.nixlore.dev> <69031.rc325763781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69031#discussion_r325780101
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/icons.nix b/nixos/modules/config/xdg/icons.nix
> @@ -19,9 +19,15 @@ with lib;
> [...]
>      ];
>  
> -    environment.profileRelativeSessionVariables = {
> -      XCURSOR_PATH = [ "/share/icons" ];
> -    };
> +    environment.profileRelativeSessionVariables.XCURSOR_PATH = [
> +      "/share/icons"
> +      "/share/pixmaps"

That won't work, will it? Maybe we could do something if this was bash, but given that it's the more restrictive PAM format maybe not.
