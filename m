From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 13:32:03 +0000
Message-ID: <72029.rc392228613@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc374942638@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc374942638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392228613
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +          name = lib.mkOption {
> +            description = "The name of the TCTI, e.g. tabrmd or device";
> +            type = with lib.types; nullOr (enum [ "tabrmd" "device" ] );
> +            default = "device";
> +          };
> +
> +          deviceConf = lib.mkOption {
> +            description = "Configuration part of the device TCTI, e.g. the path to the TPM device";

I've inserted a link to the documentation for the format.
