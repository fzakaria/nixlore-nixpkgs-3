From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certmgr: init
Date: Mon, 06 Aug 2018 19:30:13 +0000
Message-ID: <44556.rc208003765@nixpkgs.nixlore.dev>
In-Reply-To: <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
References: <44556@nixpkgs.nixlore.dev> <44556.patch.004e7fb6fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44556#discussion_r208003765
X-GitHub-Login: infinisil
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

From the linked certmgr config description I see that there's the `auth_key_file` field: 
> auth_key_file: optional, if defined read the auth_key from this. If auth_key and auth_key_file is defined, auth_key is used.

So I think this assertion message should be changed to point at this instead. And then it seems that the `impSpecs` option can be removed (and `declSpecs` be renamed to `specs`) completely (my `either path (submodule {` suggestion from before doesn't apply then).
