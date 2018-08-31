From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud module: init
Date: Fri, 31 Aug 2018 23:00:56 +0000
Message-ID: <44994.rc214492186@nixpkgs.nixlore.dev>
In-Reply-To: <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
References: <44994@nixpkgs.nixlore.dev> <44994.patch.9bdd7afc28c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44994#discussion_r214492186
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,371 @@
> [...]
> +        Options for PHP's php.ini file for nextcloud.
> +      '';
> +    };
> +
> +    autoconfig = {
> +      dbtype = mkOption {
> +        type = types.str;
> +        default = "sqlite";

how about using an enum here? This is especiall helpful when viewing the options in `man configuration.nix`.
