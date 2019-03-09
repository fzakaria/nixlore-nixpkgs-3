From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sat, 09 Mar 2019 16:55:29 +0000
Message-ID: <56719.rc264006297@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc262237054@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc262237054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r264006297
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,123 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    services.postgresql.enable = true;
> +
> +    users = {
> +      users.miniflux = {

I went by not using `DynamicUser` since `JoinsNamespaceOf` made more sense security wise than sharing `/tmp` for a web app.
