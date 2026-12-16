From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musivault: init at 1.16.2; nixos/musivault: init module
Date: Wed, 16 Dec 2026 22:36:01 +0000
Message-ID: <523085.rc4954288041@nixpkgs.nixlore.dev>
In-Reply-To: <523085.patch.41c03ede25c9@nixpkgs.nixlore.dev>
References: <523085@nixpkgs.nixlore.dev> <523085.patch.41c03ede25c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523085#discussion_r4954288041
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216223601.6SxEJ1KgI4sKBTRmWUqKAWCRZJTwXAWBJvXarNNEdSs@z>

> diff --git a/nixos/modules/services/web-apps/musivault.nix b/nixos/modules/services/web-apps/musivault.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +      unitConfig.RequiresMountsFor = [ cfg.dataDir ];
> +
> +      serviceConfig = {
> +        ExecStart = lib.getExe cfg.package;
> +        DynamicUser = true;
> +        StateDirectory = "musivault";
> +        WorkingDirectory = "/var/lib/musivault";

`cfg.dataDir`?
