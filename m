From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sat, 23 Nov 2019 19:01:52 +0000
Message-ID: <73223.rc349885175@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc349884320@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc349884320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349885175
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phpfpm.nix b/nixos/tests/phpfpm.nix
> @@ -0,0 +1,71 @@
> [...]
> +      services.httpd.adminAddr = "admin@example.com";
> +      services.httpd.extraModules = [ "proxy_fcgi" ];
> +      services.httpd.extraConfig = ''
> +        Alias /site1 /var/www/site1
> +        <Directory /var/www/site1>
> +          <FilesMatch "\.php$">
> +            <If "-f %{REQUEST_FILENAME}">
> +              SetHandler "proxy:unix:${config.services.phpfpm.pools.site1.socket}|fcgi://localhost/"

Simply following apache documentation: https://cwiki.apache.org/confluence/display/httpd/PHP-FPM
