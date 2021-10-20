From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Wed, 20 Oct 2021 03:47:00 +0000
Message-ID: <85039.rc732394217@nixpkgs.nixlore.dev>
In-Reply-To: <85039.patch.f3e9d48fcc76@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.patch.f3e9d48fcc76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r732394217
X-GitHub-Login: danderson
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

amd64_edac here makes initrd building fail for me when I set `hardware.rasdaemon.testing = true`. AFAICT, CONFIG_EDAC_AMD64 isn't enabled on the standard NixOS kernels, so initrd building fails when it tries to incorporate it. Tried with both a 4.19 and a 5.10 kernel, both failed in the same way.

Doing another build run now with a kernel patch to enable EDAC_AMD64, to see if that fixes it.
