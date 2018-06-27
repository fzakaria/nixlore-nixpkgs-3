From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Wed, 27 Jun 2018 20:36:11 +0000
Message-ID: <34985.rc198632502@nixpkgs.nixlore.dev>
In-Reply-To: <34985.rc169859829@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev> <34985.rc169859829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#discussion_r198632502
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -40,7 +40,22 @@ let
> [...]
>    ''));
>  
> -  configFile = pkgs.writeText "nginx.conf" ''
> +  configFile = if cfg.reformatConfigFile then configFileFormatted else configFileUnformatted;
> +
> +  configFileFormatted = pkgs.runCommand "nginx.conf" {
> +    inherit configFileUnformatted;
> +    passAsFile = [ "configFileUnformatted" ];

@Baughn I can confirm the above two lines are not necessary.

Could you remove them? I would love to have this merged.
