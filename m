From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/rasdaemon: init with 0.6.7
Date: Tue, 19 Oct 2021 18:50:09 +0000
Message-ID: <85039.rc732152453@nixpkgs.nixlore.dev>
In-Reply-To: <85039.rc732082494@nixpkgs.nixlore.dev>
References: <85039@nixpkgs.nixlore.dev> <85039.rc732082494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85039#discussion_r732152453
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/rasdaemon.nix b/nixos/modules/services/hardware/rasdaemon.nix
> @@ -0,0 +1,171 @@
> [...]
> +      ++ optionals (cfg.testing) [
> +        # edac_core and amd64_edac should get loaded automatically
> +        # i7core_edac may not be, and may not be required, but should load successfully
> +        "edac_core"
> +        "amd64_edac"
> +        "i7core_edac"
> +        "mce-inject"
> +        "aer-inject"

i've got that one too (ryzen 2700), as well as `edac_core`
both are listed by `lsmod` as "Used by" `amd64_edac`
i believe that means loading `amd64_edac` also loads `edac_mce_amd` and `edac_core`
