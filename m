From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rayfish: init
Date: Fri, 18 Dec 2026 20:51:54 +0000
Message-ID: <601808.rc4983146872@nixpkgs.nixlore.dev>
In-Reply-To: <601808.patch.0850ba822fef@nixpkgs.nixlore.dev>
References: <601808@nixpkgs.nixlore.dev> <601808.patch.0850ba822fef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601808#discussion_r4983146872
X-GitHub-Login: debtquity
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

can inherit maintainers for package here as well
