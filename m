From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rutorrent: init at 3.10-beta
Date: Mon, 08 Jun 2020 20:04:10 +0000
Message-ID: <85613.rc436968083@nixpkgs.nixlore.dev>
In-Reply-To: <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev> <85613.patch.f1408f7a39b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613#discussion_r436968083
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
> @@ -0,0 +1,281 @@
> [...]
> +            pools.rutorrent = {
> +              user = "rutorrent";
> +              group = "rtorrent";
> +              settings = mapAttrs (name: mkDefault) {
> +                "listen.owner" = config.services.nginx.user;
> +                "listen.group" = config.services.nginx.group;
> +              } // cfg.poolSettings;
> +              phpEnv."PATH" = with pkgs; lib.makeBinPath [ php curl procps gzip ];

Is this intentionally different to the plugin dependencies?
