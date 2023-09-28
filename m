From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Thu, 28 Sep 2023 14:02:00 +0000
Message-ID: <81460.rc1340207289@nixpkgs.nixlore.dev>
In-Reply-To: <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.patch.1869818c57d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1340207289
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

We should move this to a full fledged module system assertion to make it UX wise a lot better.
Right now I receive the following error which is a bit confusing.

```
       … while evaluating a branch condition

         at /nix/store/4h9mf2ydqjgjawihf3zkshkznm4mkavg-source/lib/customisation.nix:256:8:

          255|       drv' = (lib.head outputsList).value;
          256|     in if drv == null then null else
             |        ^
          257|       lib.deepSeq drv' drv';

       … while calling the 'head' builtin

         at /nix/store/4h9mf2ydqjgjawihf3zkshkznm4mkavg-source/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '(((cfg).settings == { }) && ((cfg).keyFiles == [ ]))' failed

       at /nix/store/4h9mf2ydqjgjawihf3zkshkznm4mkavg-source/nixos/modules/services/networking/knot.nix:106:5:

          105|   configFile = if cfg.settingsFile != null then
          106|     assert cfg.settings == {} && cfg.keyFiles == [];
             |     ^
          107|     cfg.settingsFile
```
