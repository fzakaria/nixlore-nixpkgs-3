From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:18:45 +0000
Message-ID: <44556.rc208000686@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208000686
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +    assertions = with lib; singleton {
> +      assertion = !any (hasAttrByPath [ "authority" "auth_key" ]) (mapAttrsToList (_: value: value) cfg.declSpecs);
> +      message = "services.certmgr.declSpecs are added to the Nix store rendering them world readable. Use impSpecs if you want to include auth_key";
> +    };
> +
> +    systemd.services.certmgr = mkIf cfg.enable {
> +      description = "certmgr";
> +      path = [ pkgs.bash ];

Is bash not included by default? I would've thought it was.
