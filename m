From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Thu, 22 Feb 2018 05:45:10 +0000
Message-ID: <34985.rc169859829@nixpkgs.nixlore.dev>
In-Reply-To: <34985.patch.76ebe2c029c6@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev> <34985.patch.76ebe2c029c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#discussion_r169859829
X-GitHub-Login: fpletz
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

I do not think that these two lines are needed because the reference to `configFileUnformatted` in the multi-line string below is directly to the store path that `writeText` creates a few lines further down.
