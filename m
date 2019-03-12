From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Tue, 12 Mar 2019 10:20:50 +0000
Message-ID: <56719.rc264607065@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc264022911@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc264022911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264607065
X-GitHub-Login: bricewge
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

I finally found a way to do it without the deprecated option.
