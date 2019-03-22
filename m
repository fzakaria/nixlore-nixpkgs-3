From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: always test the generated configuration
Date: Fri, 22 Mar 2019 10:49:23 +0000
Message-ID: <58033.rc268119113@nixpkgs.nixlore.dev>
In-Reply-To: <58033.rc267732938@nixpkgs.nixlore.dev>
References: <58033@nixpkgs.nixlore.dev> <58033.rc267732938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58033#discussion_r268119113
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

For future reference in case anyone sees this I'd like to correct my mistake I noticed. If specifying the config file you have to use `${httpd}/bin/httpd -t -f $out` instead of the apachectl wrapper (which assumes a hard coded location for the config file).
