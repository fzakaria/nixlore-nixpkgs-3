From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sun, 10 Mar 2019 04:12:53 +0000
Message-ID: <56719.rc264022911@nixpkgs.nixlore.dev>
In-Reply-To: <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.patch.e8b68dd4f481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264022911
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,131 @@
> [...]
> +      requires = [ "postgresql.service" ];
> +      after = [ "network.target" "postgresql.service" ];
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.miniflux}/bin/miniflux";
> +        User = cfg.user;
> +        Group = cfg.group;
> +        PermissionsStartOnly = true;

Please choose a way to write the service without this. There are several options.
