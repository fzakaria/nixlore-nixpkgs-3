From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 21 Oct 2019 09:36:25 +0000
Message-ID: <60788.rc336921583@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336921583
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,463 @@
> [...]
> +        type = lib.types.attrs;
> +        default = {};
> +        description = ''
> +          Extra environment variables to pass to all mastodon services
> +        '';
> +      };
> +
> +      automaticMigrations = lib.mkOption {

I was just saying in IRC how i think this should be a standard option for any service which has state that needs to be updated between versions. Many services don't provide this. A big :+1: for this option!
