From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/displayManager: make autoLogin options independent of DM type
Date: Sun, 12 Apr 2020 18:50:28 +0000
Message-ID: <85065.rc407237914@nixpkgs.nixlore.dev>
In-Reply-To: <85065.rc407181882@nixpkgs.nixlore.dev>
References: <85065@nixpkgs.nixlore.dev> <85065.rc407181882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85065#discussion_r407237914
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -37,6 +37,12 @@ let
>  in
>  
>  {
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "xserver" "displayManager" "gdm" "autoLogin" "enable" ]

Yeah, I'm just now noticing that and it's a bit strange. Will do :+1:
