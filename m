From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init: statik, Update: easyjson, quicktemplate, nodePackages: meguca, meguca, hydron
Date: Sat, 23 Mar 2019 16:10:44 +0000
Message-ID: <57527.rc268399954@nixpkgs.nixlore.dev>
In-Reply-To: <57527.patch.40d7079f791a@nixpkgs.nixlore.dev>
References: <57527@nixpkgs.nixlore.dev> <57527.patch.40d7079f791a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57527#discussion_r268399954
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -102,8 +110,16 @@ in with lib; {
>  
>        preStart = ''
>          # Ensure folder exists or create it and links and permissions are correct
> -        mkdir -p ${escapeShellArg cfg.dataDir}
> -        ln -sf ${pkgs.meguca}/share/meguca/www ${escapeShellArg cfg.dataDir}
> +        mkdir -p ${escapeShellArg cfg.dataDir}/www
> +        rm -rf ${escapeShellArg cfg.dataDir}/www/videos

Not sure how safe it is to try to delete files here
