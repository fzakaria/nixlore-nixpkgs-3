From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Thu, 27 Dec 2018 18:27:00 +0000
Message-ID: <52638.rc244203388@nixpkgs.nixlore.dev>
In-Reply-To: <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
References: <52638@nixpkgs.nixlore.dev> <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52638#discussion_r244203388
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        Type = "simple";
> +        PrivateTmp = false;
> +        ExecStart = "${cfg.package}/bin/miniflux";
> +        EnvironmentFile = configFile;
> +        User = cfg.user;

Forgot to set the group
