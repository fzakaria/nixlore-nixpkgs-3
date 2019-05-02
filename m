From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: Sandbox the service using systemd
Date: Thu, 02 May 2019 10:07:01 +0000
Message-ID: <60646.rc280356597@nixpkgs.nixlore.dev>
In-Reply-To: <60646.rc280246019@nixpkgs.nixlore.dev>
References: <60646@nixpkgs.nixlore.dev> <60646.rc280246019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60646#discussion_r280356597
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

Yes I'm all for locking the state directory down under `/var/lib/` my question was asking if the directory name under `/var/lib/` needs to be an option? Could the state directory not be hard coded to `/var/lib/nginx` (in other words `StateDirectory = "nginx";`? Is there value to the user in allowing choice of the directory name here?
