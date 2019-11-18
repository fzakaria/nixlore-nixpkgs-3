From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 18 Nov 2019 20:28:27 +0000
Message-ID: <73223.rc347592937@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r347592937
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -93,11 +85,13 @@ let
>          user = mkOption {
>            type = types.str;
>            description = "User account under which this pool runs.";
> +          example = "nginx";

How about `example = literalExample "config.services.nginx.user";`?
