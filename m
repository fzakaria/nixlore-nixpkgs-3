From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Wed, 10 Jun 2020 07:40:22 +0000
Message-ID: <87833.rc437921781@nixpkgs.nixlore.dev>
In-Reply-To: <87833.rc437807582@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev> <87833.rc437807582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#discussion_r437921781
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -476,6 +473,35 @@ in
> [...]
> +          ReadWritePaths = [ cfg.dataDir ];
> +          # Capabilities
> +          CapabilityBoundingSet = "";
> +          # Security
> +          NoNewPrivileges = true;
> +          # Sandboxing
> +          ProtectSystem = "strict";
> +          ProtectHome = mkDefault true;

I don't see advantages of mkForce here. We only want to provide good defaults here but don't make it harder for users that have other use cases in mind.
