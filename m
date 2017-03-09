From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx alias directive
Date: Thu, 09 Mar 2017 21:55:57 +0000
Message-ID: <23672.rc105280871@nixpkgs.nixlore.dev>
In-Reply-To: <23672.rc105277025@nixpkgs.nixlore.dev>
References: <23672@nixpkgs.nixlore.dev> <23672.rc105277025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23672#discussion_r105280871
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -158,6 +158,7 @@ let
>            server_name ${serverName} ${concatStringsSep " " vhost.serverAliases};
>            ${acmeLocation}
>            ${optionalString (vhost.root != null) "root ${vhost.root};"}
> +          ${optionalString (vhost.alias != null) "alias ${vhost.alias};"}

Huh; I thought I tested it, but I must have missed something.  That bit is now removed.
