From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rayfish: init
Date: Fri, 18 Dec 2026 22:02:17 +0000
Message-ID: <601808.rc4983823395@nixpkgs.nixlore.dev>
In-Reply-To: <601808.rc4983146872@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.rc4983146872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983823395
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rayfish.nix b/nixos/modules/services/networking/rayfish.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      checkReversePath = lib.mkDefault "loose";
> +      trustedInterfaces = [ "rayfish0" ];
> +    };
> +  };
> +
> +  meta.maintainers = with lib.maintainers; [ malix ];

Done in 7b71e793924f
