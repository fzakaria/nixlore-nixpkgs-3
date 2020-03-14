From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 16:31:45 +0000
Message-ID: <82537.rc392600829@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561299@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392600829
X-GitHub-Login: alyssais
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

Oh, I didn’t realise that. In that case, we should set it to 700, shouldn’t we? Not that it’s a big deal, but 750 makes me wonder where a group is involved.
