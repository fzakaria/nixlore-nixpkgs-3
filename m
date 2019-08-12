From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Mon, 12 Aug 2019 21:00:47 +0000
Message-ID: <66346.rc313126282@nixpkgs.nixlore.dev>
In-Reply-To: <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev> <66346.patch.478e7184f88d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#discussion_r313126282
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
> @@ -122,13 +122,13 @@ in
> [...]
>          default = config.networking.hostName;
>          example = "somewhere.example.com";
>          description = "DNS name for the urls generated in the cgi.";
>        };
>        imgUrl = mkOption {
> -        type = types.string;
> +        type = types.str;
>          default = "http://${cfg.hostName}:${builtins.toString cfg.port}/cache";

Same as for `cgiUrl` above.
