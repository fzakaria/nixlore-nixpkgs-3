From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Sun, 08 Oct 2023 08:21:46 +0000
Message-ID: <81460.rc1349650455@nixpkgs.nixlore.dev>
In-Reply-To: <81460.rc1340207289@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.rc1340207289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1349650455
X-GitHub-Login: vcunat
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

Actually, people may want to revert similar config changes when updating past PR https://github.com/NixOS/nixpkgs/pull/258361 - as such includes will surely often fail build-time validation that was disabled by accident.  (I'm sure people do want validation when *not* using secrets.)
