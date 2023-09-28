From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Thu, 28 Sep 2023 14:03:45 +0000
Message-ID: <81460.rc1340209723@nixpkgs.nixlore.dev>
In-Reply-To: <81460.rc1340207289@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.rc1340207289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1340209723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -5,10 +5,110 @@ with lib;
> [...]
> +    quoteString = s: ''"${if builtins.typeOf s == "path" then s else toString s}"'';
> +    # We don't want to walk the insides of derivation attributes.
> +    doRecurse = val: isAttrs val && !isDerivation val;
> +
> +  in result;
> +
> +  configFile = if cfg.settingsFile != null then
> +    assert cfg.settings == {} && cfg.keyFiles == [];

Also this isn't mentioned in the release-notes, so I am currently a bit confused how to migrate of the following:

```nix
      keyFiles = [
        config.sops.secrets."knot/keyFile".path
      ];
```
