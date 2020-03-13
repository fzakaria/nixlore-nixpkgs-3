From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Fri, 13 Mar 2020 13:34:45 +0000
Message-ID: <72029.rc392230127@nixpkgs.nixlore.dev>
In-Reply-To: <72029.rc374945960@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev> <72029.rc374945960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#discussion_r392230127
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
> @@ -0,0 +1,162 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable (lib.mkMerge [
> +    {
> +      # PKCS11 tools and library
> +      environment.systemPackages = lib.optionals cfg.pkcs11.enable [ (lib.getBin cfg.pkcs11.package) (lib.getLib cfg.pkcs11.package) ];
> +
> +      services.udev.extraRules = lib.optionalString cfg.applyUdevRules (udevRules cfg.tssUser cfg.tssGroup);

Done.
