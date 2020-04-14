From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 14 Apr 2020 12:34:47 +0000
Message-ID: <83104.rc408099796@nixpkgs.nixlore.dev>
In-Reply-To: <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.patch.5395397fd6ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r408099796
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -192,50 +192,136 @@ in
> [...]
> +                Please use the <varname>mandatoryExtraFeatures</varname> option
> +                for mandatory custom features.
> +              '';
> +            };
> +            supportedExtraFeatures = mkOption {
> +              type = types.listOf types.str;
> +              default = [];
> +              example = [ "big-mistake-this-ones-impure" ];

Is this option impure, or you're saying there could be a feature named impure? This implies the option itself is a big mistake and impure :).
