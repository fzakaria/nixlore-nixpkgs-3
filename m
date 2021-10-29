From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Fri, 29 Oct 2021 00:07:36 +0000
Message-ID: <85039.rc738852441@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732386485@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732386485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r738852441
X-GitHub-Login: danderson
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

They were loaded automatically, I didn't have to modprobe.
