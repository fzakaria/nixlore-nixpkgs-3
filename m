From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Tue, 07 Aug 2018 17:29:47 +0000
Message-ID: <44556.rc208318358@nixpkgs.nixlore.dev>
In-Reply-To: <44556.rc208003765@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.rc208003765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208318358
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/certmgr.nix b/nixos/modules/services/security/certmgr.nix
> @@ -0,0 +1,210 @@
> [...]
> +    };
> +
> +  };
> +
> +  config = {
> +    assertions = with lib; singleton {
> +      assertion = !any (hasAttrByPath [ "authority" "auth_key" ]) (mapAttrsToList (_: value: value) cfg.declSpecs);
> +      message = "services.certmgr.declSpecs are added to the Nix store rendering them world readable. Use impSpecs if you want to include auth_key";

Not entirely sure what you are saying here? Changed the assertion message slightly here: https://github.com/NixOS/nixpkgs/pull/44556/commits/e77155cbf3eafde44bc923e6f19b0e974a86c8f2 .. The point is that setting `auth_key` would certainly place a secret in nix-store, which we want to prevent. `auth_key_file` can be safely used, if set to a non-store-path.
