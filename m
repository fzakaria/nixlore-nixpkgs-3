From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Tue, 06 Jan 2026 08:04:29 +0000
Message-ID: <476275.rc2664021355@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2664021355
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260106080429.F-488s2xmQljs6-WpUgYETlQuYi6QcpSjhuzMEHfcF8@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +      If {option}`services.sub-store.mergeMode` is enabled, only
> +      {option}`services.sub-store.port` is opened. Otherwise, both
> +      {option}`services.sub-store.port` and {option}`services.sub-store.frontendPort`
> +      are opened.
> +    '';
> +
> +    environmentFile = lib.mkOption {

Cases like this make me wonder if it's really necessary when users can supply this directly to the systemd service.
