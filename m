From: "orbekk" <orbekk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shiny Server package, module and test
Date: Fri, 08 Dec 2017 13:50:49 +0000
Message-ID: <31872.rc155781488@nixpkgs.nixlore.dev>
In-Reply-To: <31872.rc155687185@nixpkgs.nixlore.dev>
References: <31872@nixpkgs.nixlore.dev> <31872.rc155687185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31872#discussion_r155781488
X-GitHub-Login: orbekk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/shiny-server.nix b/nixos/modules/services/web-apps/shiny-server.nix
> @@ -0,0 +1,129 @@
> [...]
> +    run_as ${cfg.user};
> +    server {
> +      listen ${toString cfg.port};
> +      location / {
> +        site_dir ${cfg.siteDir};
> +        log_dir ${cfg.logDir};
> +        bookmark_state_dir ${cfg.stateDir};
> +        directory_index ${boolToString cfg.directoryIndex};

Some, but I have a hard time imagining when they would be useful. Added another config variable to inject more options.
