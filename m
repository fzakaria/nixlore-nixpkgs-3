From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Tue, 04 Feb 2020 21:48:59 +0000
Message-ID: <72029.rc374942174@nixpkgs.nixlore.dev>
In-Reply-To: <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.patch.156b879c2e58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r374942174
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +      '';
> +      type = lib.types.submodule ({
> +        options = {
> +          enable = lib.mkEnableOption "common TPM2 TCTI environment variables";
> +
> +          name = lib.mkOption {
> +            description = "The name of the TCTI, e.g. tabrmd or device";
> +            type = with lib.types; nullOr (enum [ "tabrmd" "device" ] );

From the code it seems that `null` isn't a valid value. And for the description there's no need to mention the possible values, it will be shown from the type already. And could you expand this option description a bit? I have no idea what this is for or why it's needed.
