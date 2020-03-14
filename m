From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 16:36:24 +0000
Message-ID: <82537.rc392601168@nixpkgs.nixlore.dev>
In-Reply-To: <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.patch.415b3acf323d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392601168
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,54 @@
> [...]
> +      description = "The port to listen on for tunnel traffic (0=autoselect).";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.tailscale = {
> +      description = "Tailscale daemon";
> +      path = with pkgs; [ iproute iptables ];

If these are required by the tailscale binary they should be included in the package with wrapProgram, so that people not using the module still have the appropriate dependencies.
