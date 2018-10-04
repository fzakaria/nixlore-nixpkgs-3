From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud : added options to customize the listening address/port
Date: Thu, 04 Oct 2018 19:50:44 +0000
Message-ID: <47868.rc222805107@nixpkgs.nixlore.dev>
In-Reply-To: <47868.rc222787431@nixpkgs.nixlore.dev>
References: <47868@nixpkgs.nixlore.dev> <47868.rc222787431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47868#discussion_r222805107
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -70,7 +70,19 @@ in {
>        '';
>      };
>  
> -    nginx.enable = mkEnableOption "nginx vhost management";
> +    nginx = {
> +      enable = mkEnableOption "nginx vhost management";
> +      addr = mkOption {

:+1: for documenting on how to extend this from the nginx module, instead of duplicating options.
