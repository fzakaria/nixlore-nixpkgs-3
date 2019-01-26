From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: disable flat-volumes by default
Date: Sat, 26 Jan 2019 18:37:13 +0000
Message-ID: <54622.rc251208496@nixpkgs.nixlore.dev>
In-Reply-To: <54622.rc251207153@nixpkgs.nixlore.dev>
References: <54622@nixpkgs.nixlore.dev> <54622.rc251207153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54622#discussion_r251208496
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/pulseaudio.nix b/nixos/modules/config/pulseaudio.nix
> @@ -178,9 +178,9 @@ in {
>  
>          config = mkOption {
>            type = types.attrsOf types.unspecified;
> -          default = {};
> +          default = { flat-volumes = "no"; };

Yes that is correct :+1:
