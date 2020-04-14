From: "Valodim" <Valodim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-daemon: Organize buildMachine options with a submodule
Date: Tue, 14 Apr 2020 17:09:07 +0000
Message-ID: <83104.rc408298777@nixpkgs.nixlore.dev>
In-Reply-To: <83104.rc408269058@nixpkgs.nixlore.dev>
References: <83104@nixpkgs.nixlore.dev> <83104.rc408269058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83104#discussion_r408298777
X-GitHub-Login: Valodim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -192,50 +192,136 @@ in
> [...]
> +                Note that there is no fixed set of features. To avoid
> +                misconfiguration, this option only accepts a set of typical
> +                values.
> +                Please use the <varname>mandatoryExtraFeatures</varname> option
> +                for mandatory custom features.
> +              '';
> +            };
> +            mandatoryExtraFeatures = mkOption {

Works for me. I'll update accordingly.
