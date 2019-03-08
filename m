From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Fri, 08 Mar 2019 17:35:59 +0000
Message-ID: <56719.rc263863484@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc262237054@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc262237054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r263863484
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

So i tried using `DynamicUser` at the same time I noticed that `PrivateTmp = true` can be replaced by `JoinsNamespaceOf=postgresql.service` which is better security wise. But unfortunately those two options doesn't work together as far as I tried https://github.com/systemd/systemd/issues/7253.
Which one do you think is more important?
