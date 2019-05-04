From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 04 May 2019 22:07:36 +0000
Message-ID: <60788.rc280996918@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r280996918
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,333 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.mastodon-init-dirs = {
> +      script = ''
> +        mkdir -p ${tmpDir}
> +        mkdir -p ${logDir}
> +        mkdir -p ${cfg.dataDir}

See above comment about `dataDir` and `StateDirectory`.
