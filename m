From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] discourse: init at 2.4.1
Date: Thu, 26 Mar 2020 18:39:58 +0000
Message-ID: <83438.rc398806443@nixpkgs.nixlore.dev>
In-Reply-To: <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
References: <83438@nixpkgs.nixlore.dev> <83438.patch.301dc05d07fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83438#discussion_r398806443
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
> @@ -0,0 +1,471 @@
> [...]
> +    ];
> +
> +    services.nginx = mkIf (cfg.web.enable) {
> +      enable = true;
> +      upstreams.discourse.servers."127.0.0.1:3000" = {};
> +      virtualHosts.${cfg.hostName} = {
> +        forceSSL = cfg.web.https;
> +        enableACME = cfg.web.https;

mkDefault?
