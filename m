From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Wed, 20 Oct 2021 03:20:07 +0000
Message-ID: <85039.rc732386485@nixpkgs.nixlore.dev>
In-Reply-To: <85039.patch.f3e9d48fcc76@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.patch.f3e9d48fcc76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r732386485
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

A couple more edac modules that are loaded on my Xeon systems:
 - `ie31200_edac`: "MC support for Intel Processor E31200 memory hub controllers" on my Haswell/Supermicro system
 - `sb_edac`: "MC Driver for Intel Sandy Bridge and Ivy Bridge memory controllers" on my Broadwell/Supermicro system.
