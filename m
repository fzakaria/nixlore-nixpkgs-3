From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Wed, 04 Dec 2019 00:31:40 +0000
Message-ID: <73113.rc353495254@nixpkgs.nixlore.dev>
In-Reply-To: <73113.rc352902867@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev> <73113.rc352902867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#discussion_r353495254
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -115,122 +113,137 @@ let
> [...]
> +        <VirtualHost ${concatMapStringsSep " " (listen: "${listen.ip}:${toString listen.port}") listen}>
> +            ServerName ${hostOpts.hostName}
> +            ${concatMapStrings (alias: "ServerAlias ${alias}\n") hostOpts.serverAliases}
> +            ServerAdmin ${adminAddr}
> +            <IfModule mod_ssl.c>
> +                SSLEngine off
> +            </IfModule>
> +            ${acmeChallenge}

As it is:
```
useACME = hostOpts.enableACME || hostOpts.useACMEHost != null;
acmeChallenge = optionalString useACME ''
...
```
