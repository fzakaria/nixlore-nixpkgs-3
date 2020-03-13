From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 13:51:29 +0000
Message-ID: <72029.rc392239654@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc374942174@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc374942174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392239654
X-GitHub-Login: lschuermann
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

> Like do you need to set `abrmd.enable` if this is set to `tabrmd`?

Ultimately that would make sense in most scenarios, but I'd deliberately not couple the environment variables to the running daemon. Setting the environment variables is a method of overriding the automatic TCTI detection of many programs and I'm actively running the userspace resource manager for development while using the device (kernel resource manager) TCTI for everything else.
