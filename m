From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 25 Nov 2019 01:59:34 +0000
Message-ID: <73223.rc349968116@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc349884320@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc349884320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349968116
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

Sorry for the lackluster answer, this is just the way I've always seen it done and never really thought too much about it. Here is the actual explanation of **why** it needs to be done that way: https://www.linuxquestions.org/questions/linux-server-73/understanding-apache-proxy-unix-sockets-with-pipe-localhost-4175627589/#post5843017
