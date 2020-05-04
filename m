From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Mon, 04 May 2020 09:51:46 +0000
Message-ID: <85862.rc419325299@nixpkgs.nixlore.dev>
In-Reply-To: <85862.patch.4d988ff0d0fa@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev> <85862.patch.4d988ff0d0fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#discussion_r419325299
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -636,6 +629,13 @@ in
>      };
>    };
>  
> +  imports = [
> +    (mkRemovedOptionModule [ "services" "nginx" "stateDir" ] ''
> +      Option services.nginx.stateDir removed. Nginx logs directory moved to /var/log/nginx and nginx cache
> +      dir moved to /var/cache/nginx.

Please pick the wording from above here.
