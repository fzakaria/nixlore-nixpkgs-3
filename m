From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow using existing ACME certificate
Date: Mon, 15 Jan 2018 13:49:20 +0000
Message-ID: <33900.rc161522673@nixpkgs.nixlore.dev>
In-Reply-To: <33900.rc161519788@nixpkgs.nixlore.dev>
References: <33900@nixpkgs.nixlore.dev> <33900.rc161519788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33900#discussion_r161522673
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -194,7 +197,7 @@ let
>              ${concatMapStringsSep "\n" listenString redirectListen}
>  
>              server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
> -            ${optionalString vhost.enableACME acmeLocation}
> +            ${acmeLocation}

Yes, you are right. I see that now.
