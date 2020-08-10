From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Mon, 10 Aug 2020 17:49:45 +0000
Message-ID: <81432.rc468075537@nixpkgs.nixlore.dev>
In-Reply-To: <81432.patch.433a183b533f@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev> <81432.patch.433a183b533f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#discussion_r468075537
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -6,23 +6,45 @@ let
> [...]
> +  commonServiceConfig = {
> +    # Capabilities
> +    CapabilityBoundingSet = "";
> +    # Security
> +    NoNewPrivileges = true;
> +    # Sandboxing
> +    ProtectSystem = "strict";
> +    ProtectHome = true;

Did you check whether `confinement.enable` works here? Because if that's the case we can even restrict access to just the relevant store paths.
