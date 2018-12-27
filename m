From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Thu, 27 Dec 2018 18:24:58 +0000
Message-ID: <52638.rc244203087@nixpkgs.nixlore.dev>
In-Reply-To: <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
References: <52638@nixpkgs.nixlore.dev> <52638.patch.c29854b49dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52638#discussion_r244203087
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,113 @@
> [...]
> +      description = "Miniflux service";
> +      wantedBy = [ "multi-user.target" ];
> +      requires = [ "postgresql.service" ];
> +      after = [ "network.target" "postgresql.service" ];
> +
> +      serviceConfig = {
> +        PermissionsStartOnly = true;
> +        Type = "simple";

`"simple"` is the default
