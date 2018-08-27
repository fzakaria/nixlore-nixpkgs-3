From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 21:25:49 +0000
Message-ID: <45638.rc213120994@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213101541@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213101541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213120994
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/incron.nix b/nixos/modules/services/monitoring/incron.nix
> @@ -0,0 +1,77 @@
> [...]
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to enable the incron daemon.";
> +      };
> +
> +      allow = mkOption {
> +        type = types.nullOr (types.listOf types.str);
> +        default = null;

Good point. I have modified the description. I hope the intent is clear enough.
