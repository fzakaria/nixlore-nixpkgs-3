From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: support overridable virtual hosts
Date: Mon, 02 Dec 2019 22:53:24 +0000
Message-ID: <73113.rc352902867@nixpkgs.nixlore.dev>
In-Reply-To: <73113.patch.79215f0df1dd@nixpkgs.nixlore.dev>
References: <73113@nixpkgs.nixlore.dev> <73113.patch.79215f0df1dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73113#discussion_r352902867
X-GitHub-Login: flokli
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

this should probably be conditionally on `enableACME`.
