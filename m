From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Wed, 01 May 2019 23:02:44 +0000
Message-ID: <60646.rc280246019@nixpkgs.nixlore.dev>
In-Reply-To: <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.patch.f9c90eb1f64b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280246019
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -442,10 +437,10 @@ in
>          ";
>        };
>  
> -      stateDir = mkOption {
> -        default = "/var/spool/nginx";
> +      stateDirName = mkOption {

Is hard coding the state directory to `/var/lib/nginx` a bad idea?
