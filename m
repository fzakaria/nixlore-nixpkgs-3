From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 06:23:49 +0000
Message-ID: <82537.rc392561646@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561299@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392561646
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +          ${optionalString (cfg.port != null) "--port ${toString cfg.port}"}
> +        '';
> +
> +        RuntimeDirectory = "tailscale";
> +        RuntimeDirectoryMode = 755;
> +
> +        StateDirectory = "tailscale";
> +        StateDirectoryMode = 750;

The default mode is 0755, which makes the daemon state directory world-readable. The daemon state contains private keys and other sensitive settings, so the upstream service config makes systemd enforce tighter permissions.
