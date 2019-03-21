From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: always test the generated configuration
Date: Thu, 21 Mar 2019 12:26:57 +0000
Message-ID: <58033.rc267732938@nixpkgs.nixlore.dev>
In-Reply-To: <58033.patch.ef86ca4bf3d2@nixpkgs.nixlore.dev>
References: <58033@nixpkgs.nixlore.dev> <58033.patch.ef86ca4bf3d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58033#discussion_r267732938
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -318,7 +318,12 @@ let
>    '';
>  
>  
> -  confFile = pkgs.writeText "httpd.conf" ''
> +  confFile = pkgs.writeTextFile {
> +    name = "httpd.conf";
> +    checkPhase = ''
> +      ${httpd}/bin/apachectl configtext $out

`${httpd}/bin/apachectl configtest -f $out`
