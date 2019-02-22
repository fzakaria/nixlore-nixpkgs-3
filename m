From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Fri, 22 Feb 2019 13:45:50 +0000
Message-ID: <51551.rc259347340@nixpkgs.nixlore.dev>
In-Reply-To: <51551.rc258107610@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev> <51551.rc258107610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#discussion_r259347340
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -630,17 +629,30 @@ in
>        }
>      ];
>  
> +    security.wrappers.nginx = {

@delroth there is still such a method https://github.com/nixcloud/nixcloud-webservices/blob/master/modules/web/webserver/lib/nginx_check_config.nix
