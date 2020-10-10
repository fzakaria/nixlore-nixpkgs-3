From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Icecream support
Date: Sat, 10 Oct 2020 09:25:04 +0000
Message-ID: <84324.rc502769298@nixpkgs.nixlore.dev>
In-Reply-To: <84324.rc502683653@nixpkgs.nixlore.dev>
References: <84324@nixpkgs.nixlore.dev> <84324.rc502683653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84324#discussion_r502769298
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/icecream/scheduler.nix b/nixos/modules/services/networking/icecream/scheduler.nix
> @@ -0,0 +1,96 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  ###### implementation
> +
> +  config = mkIf cfg.enable {
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port 8766 ];

This should only be open if `openTelnet` is set, adjusted in the new version.
