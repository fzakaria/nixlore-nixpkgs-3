From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Fri, 29 Oct 2021 03:37:51 +0000
Message-ID: <85039.rc738911261@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732386485@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732386485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r738911261
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +
> +    boot.initrd.kernelModules = cfg.extraModules
> +      ++ optionals (cfg.testing) [
> +        # edac_core and amd64_edac should get loaded automatically
> +        # i7core_edac may not be, and may not be required, but should load successfully
> +        "edac_core"
> +        "amd64_edac"
> +        "i7core_edac"

if they're loaded automatically, they don't need to be added explicitly here
i think that resolves this thread
(though i'm slightly curious to know if they're loaded as a dependency of another module or by themselves)
