From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: fix gitweb submodule
Date: Sat, 07 Apr 2018 05:35:27 +0000
Message-ID: <38527.rc179909116@nixpkgs.nixlore.dev>
In-Reply-To: <38527.patch.073089914e78@nixpkgs.nixlore.dev>
References: <38527@nixpkgs.nixlore.dev> <38527.patch.073089914e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38527#discussion_r179909116
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/gitweb.nix b/nixos/modules/services/web-servers/nginx/gitweb.nix
> @@ -22,36 +22,31 @@ in
> [...]
> +      wantedBy = [ "multi-user.target" ];
>      };
>  
>      services.nginx = {
>        virtualHosts.default = {
> -        locations."/gitweb" = {
> -          root = "${pkgs.git}/share/gitweb";
> +        locations."/gitweb/" = {

Should you also add a redirect from `/gitweb` to `/gitweb/`?
