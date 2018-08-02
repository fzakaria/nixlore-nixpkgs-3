From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/riemann: refactor config
Date: Thu, 02 Aug 2018 21:51:37 +0000
Message-ID: <44341.rc207386258@nixpkgs.nixlore.dev>
In-Reply-To: <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
References: <44341@nixpkgs.nixlore.dev> <44341.patch.1d497bbff193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44341#discussion_r207386258
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/riemann.nix b/nixos/modules/services/monitoring/riemann.nix
> @@ -64,6 +93,12 @@ in {
>            Extra Java options used when launching Riemann.
>          '';
>        };
> +      environment = mkOption {

Users can just set `systemd.services.riemann.environment` directly in their NixOS config, will work just as expected.
