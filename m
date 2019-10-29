From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanoid: add package, NixOS module and test
Date: Tue, 29 Oct 2019 19:38:26 +0000
Message-ID: <72060.rc340285767@nixpkgs.nixlore.dev>
In-Reply-To: <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
References: <72060@nixpkgs.nixlore.dev> <72060.patch.7684537e3336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72060#discussion_r340285767
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/sanoid.nix b/nixos/modules/services/backup/sanoid.nix
> @@ -0,0 +1,163 @@
> [...]
> +    autosnap = mkOption {
> +      description = "Whether to automatically take snapshots.";
> +      type = types.nullOr types.bool;
> +      default = null;
> +    };
> +
> +    extraConfig = mkOption {
> +      description = "Extra configuration for this template/dataset";

As I'm describing in NixOS/rfcs#42, introducing such `extraConfig` options has problems, so I'd rather have this PR use the approach described there. This means:
- Changing this to `settings = mkOption { type = types.attrsOf (types.nullOr (types.oneOf [ int bool str ])); ... }`
- Setting all other options in the `config` section of the (sub)module like `settings.hourly = mkDefault cfg.hourly;` instead
- Generating the config file *only* from the `cfg.settings` values. You might be able to use `lib.generators.toINI` for this

If you want to I could implement this for you
