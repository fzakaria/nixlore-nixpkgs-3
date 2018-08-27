From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] incron: init at 0.5.12
Date: Mon, 27 Aug 2018 20:43:02 +0000
Message-ID: <45638.rc213108631@nixpkgs.nixlore.dev>
In-Reply-To: <45638.rc213101541@nixpkgs.nixlore.dev>
References: <45638@nixpkgs.nixlore.dev> <45638.rc213101541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45638#discussion_r213108631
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

Yes. In the case that allow is null no file will be created. In the case that an empty array is passed an empty file would be created. These two situations have a different outcome.

An empty allow file means all users are allowed to have their own incrontab.
