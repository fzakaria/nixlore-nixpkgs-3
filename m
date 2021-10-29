From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Fri, 29 Oct 2021 03:45:35 +0000
Message-ID: <85039.rc738913263@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732394217@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732394217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r738913263
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +      ]);
> +
> +    boot.initrd.kernelModules = cfg.extraModules
> +      ++ optionals (cfg.testing) [
> +        # edac_core and amd64_edac should get loaded automatically
> +        # i7core_edac may not be, and may not be required, but should load successfully
> +        "edac_core"
> +        "amd64_edac"

hmm, at some point i had to change the module name from `amd64_edac_mod` to `amd64_edac`
i'm not sure when/where that changed, but maybe it's still the old name for you?
