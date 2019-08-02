From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/phpfpm: module cleanup
Date: Fri, 02 Aug 2019 00:17:00 +0000
Message-ID: <65706.rc309943253@nixpkgs.nixlore.dev>
In-Reply-To: <65706.rc309928505@nixpkgs.nixlore.dev>
References: <65706@nixpkgs.nixlore.dev> <65706.rc309928505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65706#discussion_r309943253
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -48,6 +31,83 @@ let
> [...]
> +        user = mkOption {
> +          type = types.str;
> +          description = "User account under which this pool runs.";
> +        };
> +
> +        group = mkOption {
> +          type = types.str;
> +          default = user;

Thank you for your explanation. I'll look into this when I get a moment.
